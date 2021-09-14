From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsequencer: 1.8.8 -> 1.8.10
Date: Tue, 14 Sep 2021 09:34:52 +0000
Message-ID: <137733.c918983992@nixpkgs.nixlore.dev>
In-Reply-To: <137733@nixpkgs.nixlore.dev>
References: <137733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137733#issuecomment-918983992
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137733` at b6fc3dff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bsequencer

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bsequencer/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
