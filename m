From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmon: 1.5.4 -> 1.5.5
Date: Sun, 15 Aug 2021 12:14:08 +0000
Message-ID: <133983.c899041538@nixpkgs.nixlore.dev>
In-Reply-To: <133983@nixpkgs.nixlore.dev>
References: <133983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133983#issuecomment-899041538
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133983` at 29e132b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kmon

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/kmon/default.nix:27:5:
```
   |
27 |     license = with licenses; [ gpl3 ];
   |     ^
```
