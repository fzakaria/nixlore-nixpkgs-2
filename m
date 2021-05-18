From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.trivial: Avoid evaluation and ${pkgs.path} dep
Date: Tue, 18 May 2021 23:36:13 +0000
Message-ID: <123597.c843635851@nixpkgs.nixlore.dev>
In-Reply-To: <123597@nixpkgs.nixlore.dev>
References: <123597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123597#issuecomment-843635851
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123597` at 35406647 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tests.trivial

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near nixos/lib/testing-python.nix:79:7:
```
   |
79 |       buildCommand =
   |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near nixos/lib/testing-python.nix:79:7:
```
   |
79 |       buildCommand =
   |       ^
```
