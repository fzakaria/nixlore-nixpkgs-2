From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 08 Oct 2021 18:03:09 +0000
Message-ID: <139887.c938998014@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#issuecomment-938998014
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails with
```
error: builder for '/nix/store/x73nfjg6bhclwrwdh3ndsdq8b27q9sf2-libyaml-cpp-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |--- a/yaml-cpp-config.cmake.in
       > |+++ b/yaml-cpp-config.cmake.in
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/x73nfjg6bhclwrwdh3ndsdq8b27q9sf2-libyaml-cpp-0.7.0.drv'.
```
even though `nix build` and `nix-build` work
