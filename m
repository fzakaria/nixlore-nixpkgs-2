From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sun, 16 Jan 2022 08:49:17 +0000
Message-ID: <150239.rc785408891@nixpkgs.nixlore.dev>
In-Reply-To: <150239.rc785385797@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev> <150239.rc785385797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#discussion_r785408891
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/tree-sitter-langs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/tree-sitter-langs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-uKfkhcm1k2Ov4fSr7ALVnpQoX/l9ssEWMn761pa7Y/c=";
> +  };
> +
> +  recipe = writeText "recipe" ''
> +    (tree-sitter-langs
> +    :repo "emacs-tree-sitter/tree-sitter-langs"
> +    :fetcher github)

Oh yay, I kind of lived without this so far, thanks for pointing it out.
