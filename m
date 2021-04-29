From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jp2a: 1.0.7 -> 1.1.0
Date: Thu, 29 Apr 2021 02:06:52 +0000
Message-ID: <121080.rc622686597@nixpkgs.nixlore.dev>
In-Reply-To: <121080.patch.855e5119a2ed@nixpkgs.nixlore.dev>
References: <121080@nixpkgs.nixlore.dev> <121080.patch.855e5119a2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121080#discussion_r622686597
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

Why did we switch to the fork? Upstream does not indicate that development moved to there.
