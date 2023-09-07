From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: init at 2.0
Date: Thu, 07 Sep 2023 22:03:28 +0000
Message-ID: <252917.rc1319157409@nixpkgs.nixlore.dev>
In-Reply-To: <252917@nixpkgs.nixlore.dev>
References: <252917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252917#discussion_r1319157409
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/liana/default.nix b/pkgs/applications/blockchains/liana/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    owner = "wizardsardine";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-cqvjPa/GXDdFv8XEPJgHfKP/Duzv+jmp1yZ1rlKPfE8=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/gui/Cargo.lock";

[IFD](https://nixos.wiki/wiki/Import_From_Derivation) is not allowed in nixpkgs. Just put the cargo lock at `pkgs/applications/blockchains/liana/Cargo.lock`.
