From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtile: 0.13.0 -> 0.16.0
Date: Sat, 25 Jul 2020 09:21:01 +0000
Message-ID: <93705.rc460385682@nixpkgs.nixlore.dev>
In-Reply-To: <93705.rc459687849@nixpkgs.nixlore.dev>
References: <93705@nixpkgs.nixlore.dev> <93705.rc459687849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93705#discussion_r460385682
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -41,7 +43,7 @@ python37Packages.buildPythonApplication rec {
>        --run 'export QTILE_SAVED_PATH=$PATH'
>    '';
>  
> -  doCheck = false; # Requires X server.
> +  doCheck = false; # Requires X server #TODO Would this not work with the usual nixos test infrastructure or xvfb?

well currently it poses a question and I answered it. It would still be nice to fix the tests in here or make them not depend on X upstream. So I guess your point is somewhat orthogonal to the tests being deactivated here.
