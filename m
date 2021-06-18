From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege-distribution: init at 5.5.0
Date: Fri, 18 Jun 2021 21:15:52 +0000
Message-ID: <127396.c864278533@nixpkgs.nixlore.dev>
In-Reply-To: <127396@nixpkgs.nixlore.dev>
References: <127396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127396#issuecomment-864278533
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127396` at 39a4c607 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- protege-distribution

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/web/protege-distribution/default.nix:70:5:
```
   |
70 |     license = with licenses; [ asl20 bsd2 epl10 lgpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 127396` at 39a4c607 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- protege-distribution

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/web/protege-distribution/default.nix:70:5:
```
   |
70 |     license = with licenses; [ asl20 bsd2 epl10 lgpl3 ];
   |     ^
```
