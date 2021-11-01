From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Mon, 01 Nov 2021 19:54:51 +0000
Message-ID: <142407.rc740488314@nixpkgs.nixlore.dev>
In-Reply-To: <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r740488314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -639,4 +639,92 @@ rec {
> [...]
> +      sha256 = "9e8ea20480cf73d0f0f3fb032d263c7536b24fd2eef71beb7d62af4e065f9ab5";
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://ant.apache.org/ivy/index.html";
> +      description = "A popular dependency manager focusing on flexibility and simplicity";
> +      license = licenses.asl20;
> +      platforms = platforms.all;

Shouldn't this be the platforms of eclipse? buildEclipsePlugin should default that to the platforms supported by eclipse.
