From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Thu, 13 Apr 2023 17:30:27 +0000
Message-ID: <226008.rc1165834672@nixpkgs.nixlore.dev>
In-Reply-To: <226008.rc1165561446@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.rc1165561446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1165834672
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, qtserialport
> +, qtdeclarative
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "SavvyCAN";

I looked into it and a lot of applications don't follow this:
from `nixpkgs` repo do `grep "^ *pname = \"[A-Z].*\"" -R ./`  -> [output](https://termbin.com/omoz8)
