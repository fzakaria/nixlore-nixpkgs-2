From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: 2.55.5 -> 2.58.0
Date: Fri, 04 Aug 2023 13:39:02 +0000
Message-ID: <247110.c1665623133@nixpkgs.nixlore.dev>
In-Reply-To: <247110@nixpkgs.nixlore.dev>
References: <247110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247110#issuecomment-1665623133
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested execution on x86_64-linux (NixOS) and examined the .desktop file 
by eyeball. LGTM!

Thank you for bringing the update and fixing the window splitting! Let's 
backport it to the stable branch also to fix the `caprine-bin` there, 
once this package proves to work on both Linux and MacOS.

On 04.08.2023 14:36, Michał wrote:
> DESCRIPTION OF CHANGES
> 
> Changelog: ***@***.*** [1]
> 
> THINGS DONE
> 
> 	* Built on platform(s)
> 
>  	* x86_64-linux
>  	* aarch64-linux
>  	* x86_64-darwin
>  	* aarch64-darwin
> 
>  	* For non-Linux: Is sandbox = true set in nix.conf? (See Nix manual
> [2])
> 
> 	* Tested, as applicable:
> 
>  	* NixOS test(s) [3] (look inside nixos/tests [4])
>  	* and/or package tests [5]
>  	* or, for functions and "core" functionality, tests in lib/tests [6]
> or pkgs/test [7]
>  	* made sure NixOS tests are linked [8] to the relevant packages
> 
>  	* Tested compilation of all packages that depend on this change
> using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD".
> Note: all changes have to be committed, also see nixpkgs-review usage
> [9]
>  	* Tested basic functionality of all binary files (usually in
> ./result/bin/)
> 
> 	* 23.11 Release Notes [10] (or backporting 23.05 Release notes [11])
> 
>  	* (Package updates) Added a release notes entry if the change is
> major or breaking
>  	* (Module updates) Added a release notes entry if the change is
> significant
>  	* (Module addition) Added a release notes entry if adding a new
> NixOS module
> 
>  	* Fits CONTRIBUTING.md [12].
> 
> @ShamrockLee [13]
> -------------------------
> 
> YOU CAN VIEW, COMMENT ON, OR MERGE THIS PULL REQUEST ONLINE AT:
> 
>  https://github.com/NixOS/nixpkgs/pull/247110 [14]
> 
> COMMIT SUMMARY
> 
>  	* d3c22d9 [15] caprine-bin: 2.55.5 -> 2.58.0
> 
> FILE CHANGES
> 
> (1 file [16])
> 
>  	* M
> pkgs/applications/networking/instant-messengers/caprine-bin/default.nix
> [17] (34)
> 
> PATCH LINKS:
> 
>  	* https://github.com/NixOS/nixpkgs/pull/247110.patch [18]
>  	* https://github.com/NixOS/nixpkgs/pull/247110.diff [19]
> 
> --
> Reply to this email directly, view it on GitHub [14], or unsubscribe
> [20].
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
> 
> Links:
> ------
> [1] https://github.com/sindresorhus/caprine/compare/v2.55.5...v2.58.0
> [2] https://nixos.org/manual/nix/stable/command-ref/conf-file.html
> [3] https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
> [4] https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
> [5] https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests
> [6] https://github.com/NixOS/nixpkgs/blob/master/lib/tests
> [7] https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
> [8] https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking
> [9] https://github.com/Mic92/nixpkgs-review#usage
> [10]
> https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md
> [11]
> https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md
> [12] https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
> [13] https://github.com/ShamrockLee
> [14] https://github.com/NixOS/nixpkgs/pull/247110
> [15]
> https://github.com/NixOS/nixpkgs/pull/247110/commits/d3c22d9268d83b4a15a02b07bed8a879060adb25
> [16] https://github.com/NixOS/nixpkgs/pull/247110/files
> [17]
> https://github.com/NixOS/nixpkgs/pull/247110/files#diff-3101b3ae3cbda61070fca8161f18aded6439fff8f383092bcd89fc6418781c38
> [18] https://github.com/NixOS/nixpkgs/pull/247110.patch
> [19] https://github.com/NixOS/nixpkgs/pull/247110.diff
> [20]
> https://github.com/notifications/unsubscribe-auth/AKQF2M6DUDIJ4EDB7KW3H53XTTUEHANCNFSM6AAAAAA3EEYPWU
