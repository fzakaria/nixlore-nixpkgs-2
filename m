From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-sharp: fix build
Date: Wed, 19 May 2021 01:52:32 +0000
Message-ID: <123603.c843684024@nixpkgs.nixlore.dev>
In-Reply-To: <123603@nixpkgs.nixlore.dev>
References: <123603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123603#issuecomment-843684024
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123603` at 8e319d3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gtk-sharp-3_0
- notify-sharp

--------

Result of `nixpkgs-review pr 123603` at 8e319d3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sparkleshare
- webkit2-sharp

  4 packages built successfully:

- appindicator-sharp
- gtk-sharp-3_0
- notify-sharp
- tests.trivial

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/libraries/gtk-sharp/3.0.nix:61:3:
```
   |
61 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gtk-sharp/3.0.nix:61:3:
```
   |
61 |   meta = {
   |   ^
```
