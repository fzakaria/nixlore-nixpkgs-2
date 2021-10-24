From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciiidoctor-web-pdf: init at 1.0.0-alpha.14
Date: Sun, 24 Oct 2021 15:58:53 +0000
Message-ID: <142727.rc735137873@nixpkgs.nixlore.dev>
In-Reply-To: <142727.patch.aa6d2df82f34@nixpkgs.nixlore.dev>
References: <142727@nixpkgs.nixlore.dev> <142727.patch.aa6d2df82f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142727#discussion_r735137873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/default.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    };
> +
> +    yarnLock = ./mathjax-yarn.lock;
> +    yarnNix = ./mathjax-yarn.nix;
> +
> +    meta = with lib; {
> +      homepage = "https://gitlab.com/djencks/asciidoctor-mathjax.js";
> +      description = "An asciidoctor.js extension to replace the built-in html asciidoctor stem processing wth server-side rendering of asciimath and latexmath expressions using the mathjax 3 javascript library";

This is a bit long for description.
