From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrho: 2020-07-14 -> 2021-03-15
Date: Fri, 09 Apr 2021 21:27:02 +0000
Message-ID: <118928.c816981270@nixpkgs.nixlore.dev>
In-Reply-To: <118928@nixpkgs.nixlore.dev>
References: <118928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118928#issuecomment-816981270
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118928` at f55466d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- distrho

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/distrho/default.nix:93:5:
```
   |
93 |     license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/distrho/default.nix:93:5:
```
   |
93 |     license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/distrho/default.nix:93:5:
```
   |
93 |     license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
   |     ^
```
