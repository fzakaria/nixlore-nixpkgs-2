From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix udev rule generation
Date: Sun, 05 Jun 2022 23:46:23 +0000
Message-ID: <176412.c1146908607@nixpkgs.nixlore.dev>
In-Reply-To: <176412@nixpkgs.nixlore.dev>
References: <176412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176412#issuecomment-1146908607
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 176412` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- fgallery
- gscan2pdf
- jpsxdec
- python310Packages.paperwork-backend
- python310Packages.paperwork-shell
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- vimix-gtk-themes
- whitesur-gtk-theme

  2 packages failed to build:

- perl532Packages.ImageSane
- perl534Packages.ImageSane

  3 packages built:

- python310Packages.sane
- python39Packages.sane
- sane-backends
```
error: builder for '/nix/store/0y95yd11s5hcqrdj0v2kwy181gxlxq30-perl5.32.1-Image-Sane-5.drv' failed with exit code 2;
       last 10 log lines:
       >
       > Test Summary Report
       > -------------------
       > t/options.t          (Wstat: 11 Tests: 2 Failed: 0)
       >   Non-zero wait status: 11
       >   Parse errors: No plan found in TAP output
       > Files=11, Tests=185,  2 wallclock secs ( 0.06 usr  0.03 sys +  0.99 cusr  0.41 csys =  1.49 CPU)
       > Result: FAIL
       > Failed 1/11 test programs. 0/185 subtests failed.
       > make: *** [Makefile:1054: test_dynamic] Error 255
       For full logs, run 'nix log /nix/store/0y95yd11s5hcqrdj0v2kwy181gxlxq30-perl5.32.1-Image-Sane-5.drv'.
error: builder for '/nix/store/j2jh2iizkzrcm1z0wz0n1kgl0w977i51-perl5.34.1-Image-Sane-5.drv' failed with exit code 2;
       last 10 log lines:
       >
       > Test Summary Report
       > -------------------
       > t/options.t          (Wstat: 11 Tests: 2 Failed: 0)
       >   Non-zero wait status: 11
       >   Parse errors: No plan found in TAP output
       > Files=11, Tests=185,  3 wallclock secs ( 0.06 usr  0.03 sys +  1.41 cusr  0.57 csys =  2.07 CPU)
       > Result: FAIL
       > Failed 1/11 test programs. 0/185 subtests failed.
       > make: *** [Makefile:1051: test_dynamic] Error 255
       For full logs, run 'nix log /nix/store/j2jh2iizkzrcm1z0wz0n1kgl0w977i51-perl5.34.1-Image-Sane-5.drv'.
error: 2 dependencies of derivation '/nix/store/0bw71qvvzhnm7qzxla3d0b8mzzd5hy2s-review-shell.drv' failed to build
```
