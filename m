From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brook: 20200201 -> 20210701
Date: Sun, 22 Aug 2021 09:13:51 +0000
Message-ID: <135113.c903238426@nixpkgs.nixlore.dev>
In-Reply-To: <135113@nixpkgs.nixlore.dev>
References: <135113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135113#issuecomment-903238426
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135113` at 960c5f47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- brook

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/brook/default.nix:19:5:
```
   |
19 |     license = with licenses; [ gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 135113` at 232b2f89 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- brook
