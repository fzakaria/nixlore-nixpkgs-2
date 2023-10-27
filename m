From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Fri, 27 Oct 2023 11:23:03 +0000
Message-ID: <249553.rc1374430229@nixpkgs.nixlore.dev>
In-Reply-To: <249553.rc1347719249@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.rc1347719249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1374430229
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +  version = "1.0.8";
> +  src = fetchFromGitHub {
> +      owner = "nomic-ai";
> +      repo = "gpt4all";
> +      rev = "39acbc837816ea9c7673bfe5cf83aeaed95b2c5f";

Please add a comment which version this represents, why this isn't a tag and how that'll change once Vulkan support is figured out.
