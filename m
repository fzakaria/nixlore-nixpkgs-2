From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Fri, 03 Nov 2023 07:35:10 +0000
Message-ID: <244777.rc1381236764@nixpkgs.nixlore.dev>
In-Reply-To: <244777.patch.ddd668a4249c@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev> <244777.patch.ddd668a4249c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#discussion_r1381236764
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
> @@ -0,0 +1,73 @@
> [...]
> +, cmake
> +, fetchFromGitHub
> +, gcc
> +, git
> +
> +, clangStdenv
> +, llvmPackages_9
> +

Could you remove the unnecessary whitespace from the code? We need to maintain the same style as other packages, like https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pp/ppsspp/package.nix#L20
