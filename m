From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite2: pull in libgcc if not using gcc for compilation
Date: Mon, 13 Sep 2021 10:38:41 +0000
Message-ID: <123420.c918064553@nixpkgs.nixlore.dev>
In-Reply-To: <123420@nixpkgs.nixlore.dev>
References: <123420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123420#issuecomment-918064553
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this actually working with aarch64-darwin though? iirc graphite2 would always fail when built with clang (and thus without libgcc)

> On 13. Sep 2021, at 12:01, Vladimír Čunát ***@***.***> wrote:
> 
> ﻿
> This causes a huge aarch64-darwin regression (~8k): https://hydra.nixos.org/eval/1704118?compare=nixpkgs-unstable-aarch64-darwin
> 
> libgcc build says
> 
> *** Configuration aarch64-apple-darwin not supported
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android.
