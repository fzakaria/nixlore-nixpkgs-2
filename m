From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Wed, 17 Mar 2021 11:17:16 +0000
Message-ID: <116608.c801001249@nixpkgs.nixlore.dev>
In-Reply-To: <116608@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608#issuecomment-801001249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116608` at 438fc4d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- distrho <https://gist.github.com/16e86e0b83a313fcfb3ba6b55f437543>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/distrho/default.nix:81:5:
```
   |
81 |     license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/distrho/default.nix:81:5:
```
   |
81 |     license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/distrho/default.nix:81:5:
```
   |
81 |     license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
   |     ^
```
