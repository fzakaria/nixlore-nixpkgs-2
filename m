From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add vim-clap, coc-clap, coc-explorer, coc-markdownlint, coc-vimlsp, vim-osc52, vim-poweryank
Date: Sat, 15 Aug 2020 22:18:07 +0000
Message-ID: <91894.rc471039137@nixpkgs.nixlore.dev>
In-Reply-To: <91894.patch.679c26076cba@nixpkgs.nixlore.dev>
References: <91894@nixpkgs.nixlore.dev> <91894.patch.679c26076cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91894#discussion_r471039137
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -764,4 +765,30 @@ self: super: {
> [...]
> +          libgit2
> +          libiconv
> +        ];
> +
> +        cargoSha256 = "1rldd3rg8r2bczlv8iqws40bmf0k7is6nvi5qyg1mqqd3l6sml8i";
> +      };
> +    in ''
> +      cp ${maple-bin}/bin/maple $target/bin/maple

can we just do a link, instead of copying?
```suggestion
      ln -s ${maple-bin}/bin/maple $target/bin/maple
```
