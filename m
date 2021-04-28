From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 4.2.0 -> 4.2.1
Date: Wed, 28 Apr 2021 21:31:02 +0000
Message-ID: <121073.c828793182@nixpkgs.nixlore.dev>
In-Reply-To: <121073@nixpkgs.nixlore.dev>
References: <121073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121073#issuecomment-828793182
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121073` at 1bd69f08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cheat

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/cheat/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl3 mit ];
   |     ^
```
--------

Result of `nixpkgs-review pr 121073` at 1bd69f08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cheat

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/cheat/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl3 mit ];
   |     ^
```
