From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Thu, 14 Sep 2023 02:13:36 +0000
Message-ID: <249553.rc1325262779@nixpkgs.nixlore.dev>
In-Reply-To: <249553.rc1305920816@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.rc1305920816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1325262779
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = let
> +    system = {
> +      "x86_64-linux" = {
> +        name = "x86_64";
> +        hash = "sha256-lrX44Tl4TZzhGuosttOdeGaUPXy1dJF69I7KTMyzGhI=";
> +      };
> +    }.${stdenv.system} or (throw "Unsupported system");
> +  in fetchPypi {

^ @SuperSandro2000 friendly ping
