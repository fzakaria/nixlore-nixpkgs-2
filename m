From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exprtk: init at 2021-12-31
Date: Thu, 26 Jan 2023 11:09:58 +0000
Message-ID: <212655.rc1087703116@nixpkgs.nixlore.dev>
In-Reply-To: <212655.rc1087685929@nixpkgs.nixlore.dev>
References: <212655@nixpkgs.nixlore.dev> <212655.rc1087685929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212655#discussion_r1087703116
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exprtk/default.nix b/pkgs/development/libraries/exprtk/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-5/k+y3gNJeggfwXmtAVqmaiV+BXX+WKtWwZWcQSrQDM=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/include
> +    mv exprtk.hpp $out/include/exprtk.hpp

Done
