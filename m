From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.8.1 - 4.0.0
Date: Sun, 03 Jul 2022 14:15:25 +0000
Message-ID: <180012.c1173098666@nixpkgs.nixlore.dev>
In-Reply-To: <180012@nixpkgs.nixlore.dev>
References: <180012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173098666
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me if everything builds successfully.

On July 3, 2022 6:56:26 AM PDT, "Leiser Fernández Gallo" ***@***.***> wrote:
>
>###### Description of changes
>
>(https://github.com/darktable-org/darktable/releases/tag/release-4.0.0)
>
>###### Things done
>
>
>- Built on platform(s)
>  - [x ] x86_64-linux
>  - [ ] aarch64-linux
>  - [ ] x86_64-darwin
>  - [ ] aarch64-darwin
>- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>- [x] Tested, as applicable:
>  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
>  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
>  - or, for functions and &quot;core&quot; functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
>- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run &quot;nixpkgs-review rev HEAD&quot;`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
>- [x ] Tested basic functionality of all binary files (usually in `./result/bin/`)
>- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
>  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>  - [ ] (Module updates) Added a release notes entry if the change is significant
>  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
>  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
>- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
>
>
***@***.*** @flosse @mrVanDalo @paperdigits
>
>You can view, comment on, or merge this pull request online at:
>
>  https://github.com/NixOS/nixpkgs/pull/180012
>
>-- Commit Summary --
>
>  * Darktable 3.8.1 -&gt; Darktable 4.0.0
>
>-- File Changes --
>
>    M pkgs/applications/graphics/darktable/default.nix (4)
>
>-- Patch Links --
>
>https://github.com/NixOS/nixpkgs/pull/180012.patch
>https://github.com/NixOS/nixpkgs/pull/180012.diff
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/180012
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***&gt;
