From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune-release: 1.6.2 -> 2.0.0
Date: Sun, 25 Jun 2023 10:11:56 +0000
Message-ID: <239610.rc1241120603@nixpkgs.nixlore.dev>
In-Reply-To: <239610.patch.83bdfad7f57d@nixpkgs.nixlore.dev>
References: <239610@nixpkgs.nixlore.dev> <239610.patch.83bdfad7f57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239610#discussion_r1241120603
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
> @@ -34,6 +34,10 @@ in buildDunePackage rec {
>    '';
>  
>    preCheck = ''
> +    export HOME=$TMPDIR
> +    git config --global user.email "nix-builder@nixos.org"
> +    git config --global user.name "Nix Builder"

Opened https://github.com/tarides/dune-release/issues/4770 about this.
