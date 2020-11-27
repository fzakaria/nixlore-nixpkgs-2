From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Fri, 27 Nov 2020 22:59:36 +0000
Message-ID: <105175.rc531803297@nixpkgs.nixlore.dev>
In-Reply-To: <105175.r540207694@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.r540207694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r531803297
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.md b/doc/languages-frameworks/perl.md
> @@ -0,0 +1,181 @@
> [...]
> +You can fix the script by changing the first line to:
> +
> +```
> +#!/usr/bin/env perl
> +```
> +to take the Perl installation from the `PATH` environment variable, or invoke Perl directly with:
> +
> +```

```suggestion
```ShellSession
```
Please use ShellSession for these ones.
