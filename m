From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Include custom package in vim docs
Date: Tue, 20 Apr 2021 20:27:10 +0000
Message-ID: <92811.rc617009440@nixpkgs.nixlore.dev>
In-Reply-To: <92811.patch.0884fc98ab12@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev> <92811.patch.0884fc98ab12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811#discussion_r617009440
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -121,6 +121,46 @@ The resulting package can be added to `packageOverrides` in `~/.nixpkgs/config.n
> [...]
> +      repo = "vim-easygrep";
> +      rev = "d0c36a77cc63c22648e792796b1815b44164653a";
> +      sha256 = "0y2p5mz0d5fhg6n68lhfhl8p4mlwkb82q337c22djs4w5zyzggbc";
> +    };
> +  };
> +
> +in
> +

```suggestion
in
```
