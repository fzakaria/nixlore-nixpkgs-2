From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-typescript: Init at 2020-06-06
Date: Wed, 17 Jun 2020 17:18:11 +0000
Message-ID: <89553.rc441703638@nixpkgs.nixlore.dev>
In-Reply-To: <89553.rc441698442@nixpkgs.nixlore.dev>
References: <89553@nixpkgs.nixlore.dev> <89553.rc441698442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89553#discussion_r441703638
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -711,6 +711,35 @@ self: super: {
> [...]
> +                  --include-peer-dependencies \
> +                  --nodejs-10 \
> +                  --development \
> +                  --output $out/node-packages.nix \
> +                  --node-env $out/node-env.nix \
> +                  --composition $out/default.nix
> +       ''
> +     ) {});

No, I think this is not going to work without committing a generated node2nix file.
