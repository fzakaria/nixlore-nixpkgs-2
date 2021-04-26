From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmmp: switch from ffmpeg_3 to ffmpeg
Date: Mon, 26 Apr 2021 19:00:18 +0000
Message-ID: <120771.c827072705@nixpkgs.nixlore.dev>
In-Reply-To: <120771@nixpkgs.nixlore.dev>
References: <120771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120771#issuecomment-827072705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120771` at 27e8279a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qmmp

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/qmmp/default.nix:57:5:
```
   |
57 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 120771` at 27e8279a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qmmp
