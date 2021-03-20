From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genpass: 0.4.9 -> 0.4.12
Date: Sat, 20 Mar 2021 11:00:10 +0000
Message-ID: <117018.c803290822@nixpkgs.nixlore.dev>
In-Reply-To: <117018@nixpkgs.nixlore.dev>
References: <117018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117018#issuecomment-803290822
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117018` at 4872f7a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- genpass <https://gist.github.com/c428a76eaa4ee0cf8c93d00d5be468d3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/genpass/default.nix:25:5:
```
   |
25 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 117018` at 4872f7a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- genpass <https://gist.github.com/5dc2ae1d0f5d887c3a654f45bb88497b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/genpass/default.nix:25:5:
```
   |
25 |     license = licenses.agpl3;
   |     ^
```
