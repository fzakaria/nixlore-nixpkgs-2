From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/contributing: add lib.optional
Date: Mon, 17 May 2021 11:31:19 +0000
Message-ID: <121251.rc633451656@nixpkgs.nixlore.dev>
In-Reply-To: <121251.rc633168392@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev> <121251.rc633168392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251#discussion_r633451656
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -181,6 +181,21 @@
> [...]
> +  instead of
> +
> +  ```nix
> +  buildInputs = if stdenv.isDarw then [ iconv ] else null;
> +  ```
> +
> +  An exception can be made when fixing a important bug without triggering a mass rebuild.
> +  If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.

Of course it evaluates to [].
