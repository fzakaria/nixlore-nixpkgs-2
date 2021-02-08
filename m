From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: 1.17.0 -> 1.19.0
Date: Mon, 08 Feb 2021 20:42:31 +0000
Message-ID: <112431.c775444578@nixpkgs.nixlore.dev>
In-Reply-To: <112431@nixpkgs.nixlore.dev>
References: <112431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112431#issuecomment-775444578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112431` at ff122dd1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  2 packages failed to build:

- bitwarden_rs-mysql <https://gist.github.com/6cbb86e2789daf0af7adaf07d23eb6c0>
- bitwarden_rs-postgresql <https://gist.github.com/a1dbfd7ddc068e3ce9080b43c987d661>

  1 package built:

- bitwarden_rs <https://gist.github.com/76b0c0bae18e5e8985261cc0e62a5d4d> (bitwarden_rs-sqlite)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/bitwarden_rs/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
