From: "r3dl3g" <r3dl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Mon, 01 Nov 2021 20:49:52 +0000
Message-ID: <142407.rc740521040@nixpkgs.nixlore.dev>
In-Reply-To: <142407.rc740487680@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.rc740487680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r740521040
X-GitHub-Login: r3dl3g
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

As mentioned before, it was my first pull. So I didn't yet feel suitable as maintainer. But now I think I can add myself.
Btw. many other plugins also haven't a maintainer and some of them didn't work anymore. Should they be removed?
