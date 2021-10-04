From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: reference sourceRoot in description of srcs
Date: Mon, 04 Oct 2021 18:48:03 +0000
Message-ID: <140396.rc721628164@nixpkgs.nixlore.dev>
In-Reply-To: <140396.patch.6ef3c96ddf71@nixpkgs.nixlore.dev>
References: <140396@nixpkgs.nixlore.dev> <140396.patch.6ef3c96ddf71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140396#discussion_r721628164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -373,7 +373,7 @@ Additional file types can be supported by setting the `unpackCmd` variable (see
>  
>  ##### `srcs` / `src` {#var-stdenv-src}
>  
> -The list of source files or directories to be unpacked or copied. One of these must be set.
> +The list of source files or directories to be unpacked or copied. One of these must be set. Note that if you use `srcs`, you should also set `sourceRoot` or `setSourceRoot`.

Set it to what? Not even `sourceRoot` makes clear where the names come from. I could make a guess, but if my guess is right, `srcs` is badly designed and should be an attrset instead of a list, but I guess that's an improvement for another time.
