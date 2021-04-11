From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rink: 0.5.1 -> 0.6.0
Date: Sun, 11 Apr 2021 15:20:58 +0000
Message-ID: <119146.c817324897@nixpkgs.nixlore.dev>
In-Reply-To: <119146@nixpkgs.nixlore.dev>
References: <119146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119146#issuecomment-817324897
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119146` at 12518ff6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rink

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/rink/default.nix:25:5:
```
   |
25 |     license = with licenses; [ mpl20 gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 119146` at 12518ff6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rink
