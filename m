From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jp2a: 1.0.7 -> 1.1.0
Date: Fri, 30 Apr 2021 01:25:42 +0000
Message-ID: <121080.rc623525587@nixpkgs.nixlore.dev>
In-Reply-To: <121080.rc622686597@nixpkgs.nixlore.dev>
References: <121080@nixpkgs.nixlore.dev> <121080.rc622686597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121080#discussion_r623525587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jp2a/default.nix b/pkgs/applications/misc/jp2a/default.nix
> @@ -1,20 +1,37 @@
> [...]
>  stdenv.mkDerivation rec {
> -  version = "1.0.7";
> +  version = "1.1.0";
>    pname = "jp2a";
>  
>    src = fetchFromGitHub {
> -    owner = "cslarsen";
> +    owner = "Talinx";

launchpads UI is great and I have no idea how to get the upstream repo there.

Edit: at least Debian has a web UI you can find something https://salsa.debian.org/debian/jp2a/-/blob/debian/master/debian/upstream/metadata
