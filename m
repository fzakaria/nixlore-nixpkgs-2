From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/stdenv: Move non-stdenv hooks out of stdenv chapter
Date: Thu, 13 Oct 2022 18:58:31 +0000
Message-ID: <195796.rc995012542@nixpkgs.nixlore.dev>
In-Reply-To: <195796.rc995003098@nixpkgs.nixlore.dev>
References: <195796@nixpkgs.nixlore.dev> <195796.rc995003098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195796#discussion_r995012542
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1109,10 +1109,17 @@ This setup hook moves any libraries installed in the `lib64/` subdirectory into
> [...]
>  
>  This sets `SOURCE_DATE_EPOCH` to the modification time of the most recent file.
>  
> +### Other hooks
> +
> +Many other packages provide hooks, that are not part of `stdenv`. You can find
> +these in the [Hooks Reference](#chap-hooks).
> +

Now it comes right after the last hook. I don't think moving it to the bottom is an improvement, because someone who is looking for hooks is unlikely to read past the section below, as they will assume that all hooks have been discussed at that point.
