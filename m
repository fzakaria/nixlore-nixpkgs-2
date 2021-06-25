From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protege-distribution: refactor patching process and icon generation
Date: Fri, 25 Jun 2021 04:53:51 +0000
Message-ID: <128027.c868202794@nixpkgs.nixlore.dev>
In-Reply-To: <128027@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027#issuecomment-868202794
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128027` at 810f43cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- protege-distribution

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/web/protege-distribution/default.nix:72:5:
```
   |
72 |     license = with licenses; [ asl20 bsd2 epl10 lgpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 128027` at faa85f53 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- protege-distribution

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/web/protege-distribution/default.nix:76:5:
```
   |
76 |     license = with licenses; [ asl20 bsd2 epl10 lgpl3 ];
   |     ^
```
