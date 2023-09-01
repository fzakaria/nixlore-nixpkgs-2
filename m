From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: init at 0.8.0
Date: Fri, 01 Sep 2023 15:17:35 +0000
Message-ID: <252778.rc1313171650@nixpkgs.nixlore.dev>
In-Reply-To: <252778.rc1313058884@nixpkgs.nixlore.dev>
References: <252778@nixpkgs.nixlore.dev> <252778.rc1313058884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252778#discussion_r1313171650
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "castor";
> +  version = "0.8.0";
> +
> +
> +  src = fetchurl {
> +    url = "https://github.com/jolicode/castor/releases/download/v${finalAttrs.version}/castor.linux-amd64.phar";
> +    sha256 = "sha256-0lnn4mS1/DgUoRoMFvCjwQ0j9CX9XWlskbtX9roFCfc=";

Rahh I always forget this because I generate the template with nix-init :sweat_smile:
