From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs-vault: 2.17.1 -> 2.18.1b
Date: Tue, 09 Feb 2021 07:09:27 +0000
Message-ID: <112471.c775723705@nixpkgs.nixlore.dev>
In-Reply-To: <112471@nixpkgs.nixlore.dev>
References: <112471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112471#issuecomment-775723705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112471` at d63af470 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bitwarden_rs-vault

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/bitwarden_rs/vault.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
