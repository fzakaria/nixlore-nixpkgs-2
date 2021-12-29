From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Wed, 29 Dec 2021 19:11:11 +0000
Message-ID: <149532.rc776461796@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc776447896@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc776447896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r776461796
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -0,0 +1,86 @@
> [...]
> +                opt.name,
> +                result[opt.name]['loc'],
> +                opt.value['loc'],
> +            )
> +        result[opt.name] = opt.value
> +    return result
> +
> +warningsAreErrors = sys.argv[1] == "-Werror"

yeah, that's fair. will change it post haste, once the rebase to master finishes :)
