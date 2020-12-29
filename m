From: "layday" <layday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxisizer: init at 0.10.3
Date: Tue, 29 Dec 2020 09:52:45 +0000
Message-ID: <107175.c752016807@nixpkgs.nixlore.dev>
In-Reply-To: <107175@nixpkgs.nixlore.dev>
References: <107175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107175#issuecomment-752016807
X-GitHub-Login: layday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tagging me. I don’t think `pyoxidizer build` will work on Darwin without pulling in the SDK - the runtime depends on several of Apple’s frameworks.

Sent with [ProtonMail](https://protonmail.com) Secure Email.

‐‐‐‐‐‐‐ Original Message ‐‐‐‐‐‐‐
On Saturday, 19 December 2020 00:29, Matthias Beyer <notifications@github.com> wrote:

> Motivation for this change
>
> Closes [#104218](https://github.com/NixOS/nixpkgs/issues/104218)
>
> Things done
>
> - Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option sandbox in [nix.conf](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
> - Built on platform(s)
>
> - NixOS
> - macOS
> - other Linux distributions
>
> - Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> - Tested compilation of all pkgs that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
>
> - Tested execution of all binary files (usually in ./result/bin/)
> - Determined the impact on package closure size (by running nix path-info -S before and after)
> - Ensured that relevant documentation is up to date
> - Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
>
> CC [@layday](https://github.com/layday) for testing
>
> Metadata for this package is missing as I don't know what platforms it works on and also because I don't want to take maintainership. Maybe [@layday](https://github.com/layday) would like to be maintainer for this?
>
> ---------------------------------------------------------------
>
> You can view, comment on, or merge this pull request online at:
>
> https://github.com/NixOS/nixpkgs/pull/107175
>
> Commit Summary
>
> - pyoxisizer: init at 0.10.3
>
> File Changes
>
> - A [pkgs/development/tools/pyoxidizer/default.nix](https://github.com/NixOS/nixpkgs/pull/107175/files#diff-483b88c313e351862c07a8df21cef09a2ca3ad7022c0874fc609ed21de6c9cdb) (24)
> - M [pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/pull/107175/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22) (2)
>
> Patch Links:
>
> - https://github.com/NixOS/nixpkgs/pull/107175.patch
>
> - https://github.com/NixOS/nixpkgs/pull/107175.diff
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/107175), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AHNRFWE6FSO5TBHSI5BIYODSVPJTZANCNFSM4VBYGP7Q).
