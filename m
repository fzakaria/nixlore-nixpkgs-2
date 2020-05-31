From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxcso: init at 1.12.0
Date: Sun, 31 May 2020 14:13:41 +0000
Message-ID: <89249.rc432951414@nixpkgs.nixlore.dev>
In-Reply-To: <89249.patch.d552a1357125@nixpkgs.nixlore.dev>
References: <89249@nixpkgs.nixlore.dev> <89249.patch.d552a1357125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89249#discussion_r432951414
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/maxcso/default.nix b/pkgs/tools/archivers/maxcso/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "10r0vb3ndpq1pw5224d48nim5xz8jj94zhlfy29br6h6jblq8zap";
> +  };
> +
> +  buildInputs = [ libuv lz4 zlib ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {

And add this here:
```suggestion
  meta = with stdenv.lib; {
```
