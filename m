From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: 0.1.3 -> 0.2.0
Date: Fri, 08 Apr 2022 17:21:22 +0000
Message-ID: <167898.rc846336936@nixpkgs.nixlore.dev>
In-Reply-To: <167898.rc846294592@nixpkgs.nixlore.dev>
References: <167898@nixpkgs.nixlore.dev> <167898.rc846294592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167898#discussion_r846336936
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-rr/default.nix b/pkgs/development/tools/rust/cargo-rr/default.nix
> @@ -9,16 +9,16 @@
> [...]
> +    sha256 = "sha256-lQS+bp1u79iO8WGrkZSFEuonr1eYjxIQYhUvM/kBao4";
>    };
>  
> -  cargoSha256 = "0fjs76n6bbbv83s213h2dgsszgxy4hbjsclyk9m81b3bfbmmb9sa";
> +  cargoSha256 = "sha256-EkF4BRoV5rR+u5Vo+JlwsnpSpcR600oKbYZU9teg1P0=";
>  
>    passthru = {
>      updateScript = genericUpdater {

Replaced to a gitUpdater so it has support for the prefix.
