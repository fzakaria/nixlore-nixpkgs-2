From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages do not build on darwin x86_64
Date: Sun, 02 Apr 2023 16:40:38 +0000
Message-ID: <137734.c1493387331@nixpkgs.nixlore.dev>
In-Reply-To: <137734@nixpkgs.nixlore.dev>
References: <137734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137734#issuecomment-1493387331
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gcenx pinged me regarding a set of out of tree patches to make this work on Darwin. There are some caveats (e.g., printing is disabled), but it would allow some 32-bit Windows applications to run using Wine from nixpkgs.
