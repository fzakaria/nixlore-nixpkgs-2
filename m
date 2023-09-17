From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic: 2.9.1 -> 2.9.2
Date: Sun, 17 Sep 2023 07:59:41 +0000
Message-ID: <255537.rc1328059450@nixpkgs.nixlore.dev>
In-Reply-To: <255537.patch.ae56b64b7168@nixpkgs.nixlore.dev>
References: <255537@nixpkgs.nixlore.dev> <255537.patch.ae56b64b7168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255537#discussion_r1328059450
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-helper/default.nix b/pkgs/tools/graphics/vulkan-helper/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, vulkan-loader
> +, addOpenGLRunpath
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "vulkan-helper";
> +  version = "2023-09-16";

`unstable-2023-09-16`
