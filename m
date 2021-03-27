From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sat, 27 Mar 2021 08:08:50 +0000
Message-ID: <116826.rc602688404@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.29072962edec@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.29072962edec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602688404
X-GitHub-Login: AndersonTorres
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

Insert a comment explaining why the patches are needed.
