From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init
Date: Sat, 09 Apr 2022 08:42:00 +0000
Message-ID: <167060.c1093818523@nixpkgs.nixlore.dev>
In-Reply-To: <167060@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060#issuecomment-1093818523
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @linyinfeng is it common to provide this kind of configuration within NixOS? I can't find other similar examples.

It is not common, but there do exist several modules in nixpkgs generating multiple systemd services. I did a simple search on nixpkgs using the regex `systemd.services.*-\$\{'`, and found 5 examples:
- `nixos/modules/virtualisation/oci-containers.nix` <https://github.com/NixOS/nixpkgs/blob/f385210273bca4462904c3da5ab9165bb7395b26/nixos/modules/virtualisation/oci-containers.nix#L359>
- `nixos/modules/services/networking/ghostunnel.nix` <https://github.com/NixOS/nixpkgs/blob/f385210273bca4462904c3da5ab9165bb7395b26/nixos/modules/services/networking/ghostunnel.nix#L176>
- `nixos/modules/services/misc/errbot.nix` <https://github.com/NixOS/nixpkgs/blob/f385210273bca4462904c3da5ab9165bb7395b26/nixos/modules/services/misc/errbot.nix#L85>
- `nixpkgs/nixos/modules/services/networking/openvpn.nix` <https://github.com/NixOS/nixpkgs/blob/f385210273bca4462904c3da5ab9165bb7395b26/nixos/modules/services/networking/openvpn.nix#L211>
- `nixos/modules/services/backup/postgresql-wal-receiver.nix` <https://github.com/NixOS/nixpkgs/blob/f385210273bca4462904c3da5ab9165bb7395b26/nixos/modules/services/backup/postgresql-wal-receiver.nix#L169>
