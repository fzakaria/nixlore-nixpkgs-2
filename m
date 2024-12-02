From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 02 Dec 2024 16:51:24 +0000
Message-ID: <234651.rc1866221048@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1866221048
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,185 @@
> [...]
> +    inherit preferLocalBuild allowSubstitute;
> +    # Some expressions involving specialArg
> +    greeting = if specialArg "hi" then "hi" else "hello";
> +  }
> +)
> +```
> +
> +wrap around the original definition with `lib.adaptMkDerivation` to make the result build helper accept fixed-point arguments.

```suggestion
`lib.adaptMkDerivation` is able to wrap the original definition to make the resulting build helper accept fixed-point arguments.
```
