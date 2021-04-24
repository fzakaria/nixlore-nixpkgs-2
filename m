From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 16:25:28 +0000
Message-ID: <120534.rc619679258@nixpkgs.nixlore.dev>
In-Reply-To: <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619679258
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -512,3 +512,73 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
> +    # run dummy command
> +    ${phoronix-test-suite}/bin/phoronix-test-suite dummy_module.dummy-command >/dev/null
> +    # needed for Nix to register the command as successful
> +    touch $out
> +  ''
> +```
> +
> +### Running package tests

Looks auto-generated anchor of this heading collides with the heading with the same name from the rust section.You will need to add a custom anchor to make manual build.

```suggestion
### Running package tests {#ssec-package-tests-running}
```

It would be prudent if you could do that for the other headings too.
