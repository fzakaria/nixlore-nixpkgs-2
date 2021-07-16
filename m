From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-code: 3.4.1 -> 6.0.0
Date: Fri, 16 Jul 2021 03:56:22 +0000
Message-ID: <130332.c881157453@nixpkgs.nixlore.dev>
In-Reply-To: <130332@nixpkgs.nixlore.dev>
References: <130332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130332#issuecomment-881157453
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130332` at c18df8c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-code

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/elementary-code/default.nix:101:5:
```
    |
101 |     maintainers = pantheon.maintainers;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/pantheon/apps/elementary-code/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 130332` at c18df8c4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-code
