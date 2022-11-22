From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qrenderdoc` in renderdoc package: Segmentation fault
Date: Tue, 22 Nov 2022 07:49:19 +0000
Message-ID: <202291.c1323246659@nixpkgs.nixlore.dev>
In-Reply-To: <202291@nixpkgs.nixlore.dev>
References: <202291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202291#issuecomment-1323246659
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is related to Qt, see https://github.com/baldurk/renderdoc/issues/2752.
This has been fixed in upstream and works for me after setting rev in nixpkgs, thanks.
