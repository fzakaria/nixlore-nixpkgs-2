From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Thu, 01 Jul 2021 16:23:47 +0000
Message-ID: <128503.rc662431585@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r662431585
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -23,6 +23,8 @@ assertExecutable() {
>  
>  # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
>  # --suffix
> +# --prefix-dedup    ENV SEP VAL   : same as --prefix/--suffix, but adding the same value twice skips it
> +# --suffix-dedup

Documented the whole thing and replaced the suffix case with the same match to make it easier to read. I think this done now, except for squashing and rewriting the commit messages.
