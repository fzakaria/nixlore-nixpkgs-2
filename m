From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm is unconditionally installed, even when the boot.initrd.services.swraid.enable is set to false
Date: Tue, 28 Feb 2023 19:30:58 +0000
Message-ID: <215642.c1448744051@nixpkgs.nixlore.dev>
In-Reply-To: <215642@nixpkgs.nixlore.dev>
References: <215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215642#issuecomment-1448744051
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A system may still be using RAID without `boot.initrd.services.swraid.enable`. Would removing these lines break those systems?
