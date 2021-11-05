From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Fri, 05 Nov 2021 13:08:37 +0000
Message-ID: <142407.rc743646106@nixpkgs.nixlore.dev>
In-Reply-To: <142407.rc740487680@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.rc740487680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r743646106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -639,4 +639,92 @@ rec {
> [...]
> +      sha1 = "0c80c2e228a07f18efab1c56ea026448eda70c06";
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://ant.apache.org/ivy/ivyde/index.html";
> +      description = "A plugin which integrates Apache Ivy's dependency management";
> +      license = licenses.asl20;
> +      platforms = platforms.all;

> Btw. many other plugins also haven't a maintainer and some of them didn't work anymore. Should they be removed?

If there is an update that makes them work again they should be updated but if upstream no longer develops them and there are no fixes we can drop them.
