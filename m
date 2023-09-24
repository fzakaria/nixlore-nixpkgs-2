From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 11:49:33 +0000
Message-ID: <257063.rc1335167473@nixpkgs.nixlore.dev>
In-Reply-To: <257063.rc1335164621@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.rc1335164621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335167473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ripgrep
> +    lunar-python
> +    tree-sitter
> +  ] ++ (with nodePackages; [
> +    neovim
> +  ]);
> +in
> +stdenv.mkDerivation rec {

I had no idea :thinking: Well, it's not clear to me how to use finalAttrs (still a noob), so I opted with just writing out the string and removing `rec`. Hopefully that's sufficient.
