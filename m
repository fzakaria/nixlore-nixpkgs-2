From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Wed, 21 Apr 2021 02:44:39 +0000
Message-ID: <120018.c823736567@nixpkgs.nixlore.dev>
In-Reply-To: <120018@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#issuecomment-823736567
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120018` at 6636d31f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yadm

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/yadm/default.nix:38:5:
```
   |
38 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/yadm/default.nix:8:3:
```
  |
8 |   buildInputs = [ git gnupg ];
  |   ^
```
--------

Result of `nixpkgs-review pr 120018` at 6636d31f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yadm
