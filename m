From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot: disk partition temporary mounting leaked
Date: Sat, 03 Sep 2022 15:57:16 +0000
Message-ID: <187072.c1236149327@nixpkgs.nixlore.dev>
In-Reply-To: <187072@nixpkgs.nixlore.dev>
References: <187072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187072#issuecomment-1236149327
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not relevant this problem, but note that if you have a working GNU/Linux installation and want to install NixOS you don't need the installer. The installer is useful if you have a empty disk, but from Debian you can easily install just Nix and the few tools needed to perform the installation.

I suggest you look at this [chapter](https://nixos.org/manual/nixos/stable/#sec-installing-from-other-distro) of the NixOS manual, search/highlight the term `NIXOS_LUSTRATE` and follow the instructions.
