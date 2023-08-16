From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker-*: 1.0.1 -> 1.0.2
Date: Wed, 16 Aug 2023 17:07:55 +0000
Message-ID: <249559.rc1296204842@nixpkgs.nixlore.dev>
In-Reply-To: <249559.rc1296184568@nixpkgs.nixlore.dev>
References: <249559@nixpkgs.nixlore.dev> <249559.rc1296184568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249559#discussion_r1296204842
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchFromGitHub }:
>  let
> -  version = "1.0.1";
> -  srcHash = "sha256-uwKLD3fW/em6UMkkyrWxAo7T//Hkzj6WjIp5qJVtBuc=";
> +  version = "1.0.2";
> +  srcHash = "sha256-OeOKR9lTGXU2qumyXq3s/CI56IX4XiI/ZTRHNoY6MEI=";
>    vendorHash = "sha256-NYWJorVeRxbQTiirHK8gqpDddn2RsKsNWwDNdcONVQA=";

Odd, I ran `update.sh` myself to test, and it did update `vendorHash`.

We may want to add a `passthru.updateScript = ./update.sh` to one of the packages so nix-update can find it. I'd suggest woodpecker-server.
