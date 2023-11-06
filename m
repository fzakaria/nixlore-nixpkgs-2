From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Mon, 06 Nov 2023 23:17:15 +0000
Message-ID: <259479.c1797015122@nixpkgs.nixlore.dev>
In-Reply-To: <259479@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#issuecomment-1797015122
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds, just out of curiosity, I've realized that every I've came across one of your comment reviews, they were in the following style:

> Result of `nixpkgs-review pr <PR_NUMBER>` run on \<SYSTEM\> [1](https://github.com/Mic92/nixpkgs-review)
> N packages built:
>
>     * foo
>
>     * bar
>
>
>     * [ ]  `nix-update -u libtickit` works
>
>     * [ ]  package name fits guidelines
>
>     * [ ]  package version fits guidelines
>
>     * [ ]  package build on x86_64-linux
>
>     * [ ]  executables tested on x86_64-linux
>
>     * [ ]  all depending packages build
>
>     * [ ]  patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
>
>
> The last point is a nit, but since this is a refactor PR i consider it within scope. Please also document _why_ the test is disabled.

The beginning I can recognize from `nixpkgs-review`, but not the checklist. Does It come from some sort of automation tool or do you manually summarize your findings?
