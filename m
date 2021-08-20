From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add javascript section
Date: Fri, 20 Aug 2021 15:18:07 +0000
Message-ID: <133593.rc693027873@nixpkgs.nixlore.dev>
In-Reply-To: <133593.rc692970055@nixpkgs.nixlore.dev>
References: <133593@nixpkgs.nixlore.dev> <133593.rc692970055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133593#discussion_r693027873
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -0,0 +1,203 @@
> [...]
> +
> +```nix
> +configurePhase = "ln -s $node_modules node_modules";
> +```
> +
> +#### mkYarnModules {#javascript-yarn2nix-mkYarnModules}
> +
> +this will generate a derivation including the node_modules. If you have to build a derivation for an integrated web framework (rails, phoenix..), this is probably the easiest way. Plausible offers a good example of how to do this.

inside nixpkgs pkgs/servers/web-apps/plausible/default.nix I wasn't sure if I could do a file reference in markdown.
