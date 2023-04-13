From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 13 Apr 2023 00:09:44 +0000
Message-ID: <222981.rc1164789523@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1164789523
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,117 @@
> [...]
> +    cat ./Makefile
> +    ls ./src
> +    cat ../README.md
> +  '';
> +}
> +```
> +
> +Warning: Any intermediate directory names will influence the store hash.

This is very related to the problem of having to specify the source name as `source` to avoid the repository base name from influencing the store hash. Here it's somewhat unavoidable though. I don't think this is a big problem though, because the user effectively asked for it.
