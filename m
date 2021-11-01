From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Mon, 01 Nov 2021 19:54:20 +0000
Message-ID: <142407.rc740487969@nixpkgs.nixlore.dev>
In-Reply-To: <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r740487969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -639,4 +639,92 @@ rec {
> [...]
> +    srcPlugin = fetchurl {
> +      url = "https://downloads.apache.org/ant/ivyde/updatesite/ivyde-${version}/plugins/org.apache.ivyde.eclipse.resolvevisualizer_${version}.jar";
> +      sha1 = "225e0c8ccb010d622c159560638578c2fc51a67e";
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://ant.apache.org/ivy/ivyde/index.html";
> +      description = "A graph viewer of the resolved dependencies. It is an optional dependency of Apache IvyDE since it requires additional plugins to be installed (Zest).";

That is to long for description. Maybe convert it into longDescription and add a shorter description?
