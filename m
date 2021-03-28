From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sun, 28 Mar 2021 12:23:05 +0000
Message-ID: <116826.rc602872748@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc602688404@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc602688404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602872748
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsidplayfp/default.nix b/pkgs/development/libraries/libsidplayfp/default.nix
> @@ -1,45 +1,86 @@
> [...]
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "0487gap2b0ypikyra74lk1qwqwr0vncldamk5xb1db2x97v504fd";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ]
> -    ++ optionals docSupport [ doxygen graphviz ];
> +  patches = [

Added link to the upstream issue these commits were added for & note to remove the patches on next bump.
