From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Include custom package in vim docs
Date: Tue, 20 Apr 2021 20:24:25 +0000
Message-ID: <92811.rc617007860@nixpkgs.nixlore.dev>
In-Reply-To: <92811.patch.0884fc98ab12@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev> <92811.patch.0884fc98ab12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811#discussion_r617007860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -121,6 +121,60 @@ The resulting package can be added to `packageOverrides` in `~/.nixpkgs/config.n
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "ruanyl";
> +      repo = "coverage.vim";
> +      rev = "1d4cd01e1e99d567b640004a8122be8105046921";
> +      sha256 = "1vr6ylppwd61rj0l7m6xb0scrld91wgqm0bvnxs54b20vjbqcsap";
> +    };
> +  };
> +

```suggestion
```
