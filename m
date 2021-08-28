From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add espeak-ng support to brltty
Date: Sat, 28 Aug 2021 17:50:13 +0000
Message-ID: <136046.c907663490@nixpkgs.nixlore.dev>
In-Reply-To: <136046@nixpkgs.nixlore.dev>
References: <136046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136046#issuecomment-907663490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136046` at 8947899a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- brltty
- orca (gnome.orca)
- pantheon.elementary-session-settings

--------

Result of `nixpkgs-review pr 136046` at 8947899a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- brltty
- orca (gnome.orca)
- pantheon.elementary-session-settings

  3 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/tools/misc/brltty/default.nix:48:3:
```
   |
48 |   configureFlags = [
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/lib' doesn't match anything in file 'systemd/system/brltty@.service'
Near pkgs/tools/misc/brltty/default.nix:25:0:
```
   |
25 |     description = "Access software for a blind person using a braille display";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-writable-directory' doesn't match anything in file 'Programs/Makefile.in'
Near pkgs/tools/misc/brltty/default.nix:25:0:
```
   |
25 |     description = "Access software for a blind person using a braille display";
   | ^
```
