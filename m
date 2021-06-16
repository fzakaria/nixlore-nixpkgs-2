From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 09:15:49 +0000
Message-ID: <126894.rc652506846@nixpkgs.nixlore.dev>
In-Reply-To: <126894.rc652275454@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.rc652275454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652506846
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/drush/default.nix b/pkgs/development/tools/misc/drush/default.nix
> @@ -11,8 +12,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchurl {
> -    url    = "https://github.com/drush-ops/drush/archive/6.1.0.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "drush-ops";
> +    repo  = pname;
> +    rev = version;
>      sha256 = "1jgnc4jjyapyn04iczvcz92ic0vq8d1w8xi55ismqyy5cxhqj6bp";

i am currently compiling. so i will see what is the outcome
