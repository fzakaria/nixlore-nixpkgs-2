From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datadog: 0.40.1 -> 0.41.0
Date: Sun, 06 Jun 2021 20:27:40 +0000
Message-ID: <125988.c855458029@nixpkgs.nixlore.dev>
In-Reply-To: <125988@nixpkgs.nixlore.dev>
References: <125988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125988#issuecomment-855458029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125988` at 611b2258 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- home-assistant
- nixops
- python38Packages.datadog
- python38Packages.gradient
- python38Packages.gradient_statsd
- python39Packages.datadog
- python39Packages.gradient
- python39Packages.gradient_statsd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datadog/default.nix:55:3:
```
   |
55 |   meta = with lib; {
   |   ^
```
