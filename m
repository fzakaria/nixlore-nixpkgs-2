From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:04:38 +0000
Message-ID: <176557.rc932715503@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.84b5e9615665@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.84b5e9615665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932715503
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -643,7 +643,7 @@ Here are examples of package tests:
>  
>  Like [package tests](#ssec-package-tests-writing) as shown above, [NixOS module tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests) can also be linked to a package, so that the tests can be easily run when changing the related package.
>  
> -For example, assuming we're packaging `nginx`, we can link its module test via `passthru.tests`:
> +The basic way to set the `tests` attribute, if we're willing to make some assumptions, is the following. We use the `nginx` package as an example:

```suggestion
The basic way to set the `tests` attribute is the following.
We use the `nginx` package as an example:
```

Inserting that sentence makes the whole thing hard to parse. Also, you clarify the assumptions after the example, so it should be fine.
