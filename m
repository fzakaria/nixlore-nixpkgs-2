From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Sat, 29 May 2021 13:38:14 +0000
Message-ID: <112083.rc641939775@nixpkgs.nixlore.dev>
In-Reply-To: <112083.rc641936495@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev> <112083.rc641936495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#discussion_r641939775
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
> @@ -0,0 +1,322 @@
> [...]
> +      (extend
> +        (cleanSource ./src)
> +        [ ./README.md ]
> +      )
> +    ) == "src"
> +  )}")'
> +)"
> +[[ true == "$bool" ]] || die "getSubpath example 1"

Fixed. Thanks!
