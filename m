From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Thu, 05 Oct 2023 16:49:32 +0000
Message-ID: <249553.rc1347718537@nixpkgs.nixlore.dev>
In-Reply-To: <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1347718537
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  version = "1.0.8";
> +  src = fetchFromGitHub {
> +      owner = "nomic-ai";
> +      repo = "gpt4all";
> +      rev = "39acbc837816ea9c7673bfe5cf83aeaed95b2c5f";
> +      hash = "sha256-aamPt4IrzA+07N0gxt1F+Cc9/qiNL8g4CGyYjaWx144=";
> +      fetchSubmodules = true;
> +    };

Indentation...
