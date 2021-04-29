From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jp2a: 1.0.7 -> 1.1.0
Date: Thu, 29 Apr 2021 18:19:40 +0000
Message-ID: <121080.rc623286321@nixpkgs.nixlore.dev>
In-Reply-To: <121080.rc622686597@nixpkgs.nixlore.dev>
References: <121080@nixpkgs.nixlore.dev> <121080.rc622686597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121080#discussion_r623286321
X-GitHub-Login: FlorianFranzen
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

"Upstream" has not had an update in about four years and more importantly, this is also what [Ubuntu packages](https://launchpad.net/ubuntu/+source/jp2a).
