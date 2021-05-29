From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] bjumblr: 1.4.2 -> 1.6.6
Date: Sat, 29 May 2021 01:49:00 +0000
Message-ID: <124830.c850748249@nixpkgs.nixlore.dev>
In-Reply-To: <124830@nixpkgs.nixlore.dev>
References: <124830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124830#issuecomment-850748249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124830` at 8d914c11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bjumblr

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bjumblr/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 124830` at 8d914c11 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bjumblr
