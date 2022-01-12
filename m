From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: add tests
Date: Wed, 12 Jan 2022 04:02:04 +0000
Message-ID: <154583.rc782693280@nixpkgs.nixlore.dev>
In-Reply-To: <154583.r849951185@nixpkgs.nixlore.dev>
References: <154583@nixpkgs.nixlore.dev> <154583.r849951185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154583#discussion_r782693280
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -94,3 +94,6 @@ trim_trailing_whitespace = unset
>  
>  [pkgs/top-level/emscripten-packages.nix]
>  trim_trailing_whitespace = unset
> +
> +[pkgs/development/tools/gofumpt/default.nix]
> +trim_trailing_whitespace = unset

Please try this instead:

https://github.com/editorconfig-checker/editorconfig-checker#excluding-blocks
