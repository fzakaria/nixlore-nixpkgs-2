From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Mon, 17 May 2021 16:00:20 +0000
Message-ID: <97781.rc633660861@nixpkgs.nixlore.dev>
In-Reply-To: <97781.rc492449413@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev> <97781.rc492449413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#discussion_r633660861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -267,6 +268,44 @@ self: super: {
> [...]
> +      sha256 = "1mch9s2fbk068q2hrxz5ksrw4b15h8vdxg1zi9ads9s4v8rb3hcg";
> +    };
> +    app = mkYarnPackage {
> +      name = "markdown-preview-app";
> +      src = "${src}/app";
> +      packageJSON = ./plugins/markdown-preview/package.json;
> +      yarnLock = ./plugins/markdown-preview/yarn.lock;
> +      yarnNix = ./plugins/markdown-preview/yarn.nix;

Why can't we put this under nodePackages?
