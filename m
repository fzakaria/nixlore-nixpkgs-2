From: "DeskworkTrickster" <DeskworkTrickster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount not handled in a wrapper
Date: Mon, 18 Jul 2022 17:10:46 +0000
Message-ID: <181969.c1187790863@nixpkgs.nixlore.dev>
In-Reply-To: <181969@nixpkgs.nixlore.dev>
References: <181969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181969#issuecomment-1187790863
X-GitHub-Login: DeskworkTrickster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commits/master/pkgs/os-specific/linux/systemd/default.nix

I really don't know if I'm correct with this.
The thing is, that `restic` works just fine with the option and with the package when I just use it in my shell.
The `fusermount` problems only occur when used as a service.
