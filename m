From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, binutils-wrapper: add tests for hardening-flags-handling
Date: Wed, 29 Mar 2023 20:23:27 +0000
Message-ID: <217390.c1489255111@nixpkgs.nixlore.dev>
In-Reply-To: <217390@nixpkgs.nixlore.dev>
References: <217390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217390#issuecomment-1489255111
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting things about this if reviewed now:

1. I'm not sure why `nixpkgs-review` is ignoring the `broken=true` flag for these cases. Does it ignore brokenness for newly-added packages?
2. On x86_64 linux at least, `tests.hardeningFlags-clang.fortifyExplicitEnabledExecTest` is failing - almost suggesting that clang only actually has `FORTIFY_SOURCE=1` support on linux (!).
