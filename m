From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: enable tests
Date: Mon, 18 Apr 2022 23:26:34 +0000
Message-ID: <169051.rc852480832@nixpkgs.nixlore.dev>
In-Reply-To: <169051.rc851822056@nixpkgs.nixlore.dev>
References: <169051@nixpkgs.nixlore.dev> <169051.rc851822056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169051#discussion_r852480832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -37,6 +37,22 @@ stdenv.mkDerivation rec {
>      hash = "sha256-G4wL5DDbX0FqaA4cnOlVLZ25ObN8dNsRtxyas29tpDA=";
>    };
>  
> +  postPatch = ''

My rationale is different: first comes the downloadable sources (sources, patches, docs etc.), next the build inputs list and after them all the "transformative" part - unpack, patch, configure, etc.
