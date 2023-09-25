From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Mon, 25 Sep 2023 17:06:00 +0000
Message-ID: <257063.rc1336172058@nixpkgs.nixlore.dev>
In-Reply-To: <257063.rc1335235638@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.rc1335235638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1336172058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    git
> +    neovim
> +    ripgrep
> +    lunar-python
> +    tree-sitter
> +  ] ++ (with nodePackages; [
> +    neovim
> +  ]);

I chose to do it this way because more node packages might be added (`tree-sitter-cli` is one, but luckily that's a rust crate too)
