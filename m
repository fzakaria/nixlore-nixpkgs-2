From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdin-cli: init at 3.6.4
Date: Thu, 12 Aug 2021 06:21:17 +0000
Message-ID: <133178.rc687420419@nixpkgs.nixlore.dev>
In-Reply-To: <133178.rc686740844@nixpkgs.nixlore.dev>
References: <133178@nixpkgs.nixlore.dev> <133178.rc686740844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133178#discussion_r687420419
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/crowdin-cli/default.nix b/pkgs/tools/text/crowdin-cli/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, unzip
> +}:
> +
> +let
> +  pname = "crowdin-cli";
> +  version = "3.6.4";
> +in stdenv.mkDerivation {
> +  inherit pname version;

done. I usually avoid `rec` expression and follow recommendations from https://nix.dev/anti-patterns/language#rec-expression. Why do you prefer using `rec`?
