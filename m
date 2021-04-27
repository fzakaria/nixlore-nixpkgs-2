From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: ffmpeg_3 -> ffmpeg
Date: Tue, 27 Apr 2021 10:50:56 +0000
Message-ID: <120839.c827510569@nixpkgs.nixlore.dev>
In-Reply-To: <120839@nixpkgs.nixlore.dev>
References: <120839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120839#issuecomment-827510569
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120839` at 2f15ec01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qtox

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/qtox/default.nix:74:5:
```
   |
74 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 120839` at 2f15ec01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qtox
