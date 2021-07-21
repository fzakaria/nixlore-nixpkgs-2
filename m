From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkeyfinder: 2.2.4 -> 2.2.5
Date: Wed, 21 Jul 2021 21:25:50 +0000
Message-ID: <130908.c884510718@nixpkgs.nixlore.dev>
In-Reply-To: <130908@nixpkgs.nixlore.dev>
References: <130908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130908#issuecomment-884510718
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130908` at d374ba74 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- keyfinder

  7 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- keyfinder-cli
- libkeyfinder
- mixxx

--------

Result of `nixpkgs-review pr 130908` at d374ba74 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- keyfinder

  1 package skipped due to time constraints:

- mixxx

  6 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- keyfinder-cli
- libkeyfinder

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libkeyfinder/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
