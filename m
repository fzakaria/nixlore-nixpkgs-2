From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: clean up cross-compilation logic
Date: Thu, 27 May 2021 21:43:45 +0000
Message-ID: <124417.c849961906@nixpkgs.nixlore.dev>
In-Reply-To: <124417@nixpkgs.nixlore.dev>
References: <124417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124417#issuecomment-849961906
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having some issues where atk doesn't want to build anymore on my pc. It's hard to debug where the issue lies. Also happens on master (by forcing a rebuild using `--check` or `--rebuild`, so it's not clear to me why it's not working.

I don't understand what's happening.

```
error: builder for '/nix/store/y3d8v5qhzrwmgb3pwb362d9dyvrxcazr-atk-2.36.0.drv' failed with exit code 1;
       last 10 log lines:
       > Dependency gobject-introspection-1.0 found: YES 1.68.0 (cached)
       > Program g-ir-compiler found: YES (/nix/store/jxrp8rx8kwxligp0zi5fdl44bgmf1d18-gobject-introspection-1.68.0-dev/bin/g-ir-compiler)
       > Build targets in project: 15
       >
       > Option buildtype is: plain [default: debugoptimized]
       > Found ninja-1.10.2 at /nix/store/6gzaz26a84m4bn33f1zrnj4zwbnwc8cd-ninja-1.10.2/bin/ninja
       > meson: enabled parallel building
       > building
       > build flags: -j8 -l8
       > [0/52] Generating atkmarshal_c with a custom commandninja: fatal: posix_spawn: No such file or directory
       For full logs, run 'nix log /nix/store/y3d8v5qhzrwmgb3pwb362d9dyvrxcazr-atk-2.36.0.drv'.
```

No idea
