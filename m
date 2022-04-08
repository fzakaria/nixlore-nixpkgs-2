From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: 0.1.3 -> 0.2.0
Date: Fri, 08 Apr 2022 18:02:37 +0000
Message-ID: <167898.rc846364851@nixpkgs.nixlore.dev>
In-Reply-To: <167898.rc846359692@nixpkgs.nixlore.dev>
References: <167898@nixpkgs.nixlore.dev> <167898.rc846359692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167898#discussion_r846364851
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-rr/default.nix b/pkgs/development/tools/rust/cargo-rr/default.nix
> @@ -1,29 +1,29 @@
> [...]
> -    rev = version;
> -    sha256 = "01m8fdz9as2fxnzs9csvbc76qxzbb98a66dh7w4a5q855v38g0zy";
> +    rev = "v${version}";
> +    sha256 = "sha256-lQS+bp1u79iO8WGrkZSFEuonr1eYjxIQYhUvM/kBao4";
>    };
>  
> -  cargoSha256 = "0fjs76n6bbbv83s213h2dgsszgxy4hbjsclyk9m81b3bfbmmb9sa";
> +  cargoSha256 = "sha256-EkF4BRoV5rR+u5Vo+JlwsnpSpcR600oKbYZU9teg1P0=";

I fixed it; dunno how it worked before.
