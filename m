From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 15:10:04 +0000
Message-ID: <169693.c1107518330@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107518330
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi HYG https://transfer.sh/nv73OB/systemd-bootaa64.efi

Thank you! I don't see any remnants of nixos or nixpkgs there at all. `#### LoaderInfo:` is not present as well. When I build `nix-build -A pkgsCross.aarch64-multiplatform.systemd` locally I also don't see a signature in there. Looks like a bug. I'll explore it locally.
