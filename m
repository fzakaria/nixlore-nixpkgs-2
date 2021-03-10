From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 7.3.1 -> 7.4
Date: Wed, 10 Mar 2021 04:13:42 +0000
Message-ID: <115689.c794844915@nixpkgs.nixlore.dev>
In-Reply-To: <115689@nixpkgs.nixlore.dev>
References: <115689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115689#issuecomment-794844915
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115689` at 41899778 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- kstars

  1 package built:

- wcslib <https://gist.github.com/332d3bf56d8ef99ce482933dfc470628>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wcslib/default.nix:7:3:
```
  |
7 |   buildInputs = [ flex ];
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/wcslib/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
