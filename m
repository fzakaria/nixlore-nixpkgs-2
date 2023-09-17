From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic: 2.9.1 -> 2.9.2
Date: Sun, 17 Sep 2023 08:50:14 +0000
Message-ID: <255537.rc1328064784@nixpkgs.nixlore.dev>
In-Reply-To: <255537.rc1328059450@nixpkgs.nixlore.dev>
References: <255537@nixpkgs.nixlore.dev> <255537.rc1328059450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255537#discussion_r1328064784
X-GitHub-Login: aidalgol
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

Done.
