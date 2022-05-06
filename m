From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf213: add 'm4' to nativeBuildInputs (strictDeps = true)
Date: Fri, 06 May 2022 21:38:10 +0000
Message-ID: <171861.rc867230801@nixpkgs.nixlore.dev>
In-Reply-To: <171861.patch.42091a7b8b21@nixpkgs.nixlore.dev>
References: <171861@nixpkgs.nixlore.dev> <171861.patch.42091a7b8b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171861#discussion_r867230801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/2.13.nix b/pkgs/development/tools/misc/autoconf/2.13.nix
> @@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "07krzl4czczdsgzrrw9fiqx35xcf32naf751khg821g5pqv12qgh";
>    };
>  
> +  nativeBuildInputs = [ m4 ];
>    buildInputs = [ m4 perl ];

Did you check if we still need this?
