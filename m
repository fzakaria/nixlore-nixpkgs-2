From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 15:01:25 +0000
Message-ID: <101771.rc512029117@nixpkgs.nixlore.dev>
In-Reply-To: <101771.patch.7cf2ebb810fa@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.patch.7cf2ebb810fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512029117
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maturin/default.nix b/pkgs/development/python-modules/maturin/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  disabled = !isPy3k;
> +
> +  patches = [
> +    ./0001-Don-t-build-maturin-executable.patch
> +    ./0002-declare-maturin-executable.patch
> +    ./0003-install-python-module.patch

0003 along with a small change in 0001 could be upstreamed
