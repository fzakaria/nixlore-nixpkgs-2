From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1-572-g26966134 -> 11.0
Date: Wed, 04 May 2022 18:47:44 +0000
Message-ID: <164600.c1117685722@nixpkgs.nixlore.dev>
In-Reply-To: <164600@nixpkgs.nixlore.dev>
References: <164600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164600#issuecomment-1117685722
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164600` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apitrace
```
error: builder for '/nix/store/6cl348h0pavgcq0jydx77bpjgfj71h9b-apitrace-10.0.drv' failed with exit code 1;
       last 9 log lines:
       > qtPreHook
       > unpacking sources
       > unpacking source archive /nix/store/g8g58vj2xz65qgrc96m6fj5997nxbszh-source
       > source root is source
       > patching sources
       > applying patch /nix/store/9yb61256pdx1l412jghys3lid31j4hxm-glibc-2.34-compat.patch
       > patching file wrappers/dlsym.cpp
       > Hunk #1 FAILED at 34.
       > 1 out of 1 hunk FAILED -- saving rejects to file wrappers/dlsym.cpp.rej
       For full logs, run 'nix log /nix/store/6cl348h0pavgcq0jydx77bpjgfj71h9b-apitrace-10.0.drv'.
error: 1 dependencies of derivation '/nix/store/x7qilgsri3j0an810hh1wpfqbl9w71qj-review-shell.drv' failed to build
```
Also, 11 is out if you're interested (I guess it solves the issue you mentioned in the cmakeFlags section).
