From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: 1.17.0 -> 1.19.0
Date: Mon, 08 Feb 2021 20:44:35 +0000
Message-ID: <112431.c775446506@nixpkgs.nixlore.dev>
In-Reply-To: <112431@nixpkgs.nixlore.dev>
References: <112431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112431#issuecomment-775446506
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112431` at ff122dd1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- bitwarden_rs <https://gist.github.com/0613f20b6db85bb5ff72b2b161fb43cd> (bitwarden_rs-sqlite)
- bitwarden_rs-mysql <https://gist.github.com/53896718a8a03cce30ffc8e774e6ddb6>
- bitwarden_rs-postgresql <https://gist.github.com/5a2fa4a0d7623f22215ef264dd94abf1>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/bitwarden_rs/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
