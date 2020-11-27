From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on darwin
Date: Fri, 27 Nov 2020 12:28:17 +0000
Message-ID: <100748.rc531574104@nixpkgs.nixlore.dev>
In-Reply-To: <100748.patch.cfa8ff2b596f@nixpkgs.nixlore.dev>
References: <100748@nixpkgs.nixlore.dev> <100748.patch.cfa8ff2b596f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100748#discussion_r531574104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -8,11 +15,12 @@ stdenv.mkDerivation rec {
>  
>    src = fetchFromRepoOrCz {
>      repo = "tinycc";
> -    rev = upstreamVersion;
> -    sha256 = "12mm1lqywz0akr2yb2axjfbw8lwv57nh395vzsk534riz03ml977";
> +    rev = "78da4586a002275e7f4c29d0f545430f1fc055e7";

Please update the version.
