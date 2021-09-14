From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bjumblr: 1.6.6 -> 1.6.8
Date: Tue, 14 Sep 2021 06:54:41 +0000
Message-ID: <137729.c918863408@nixpkgs.nixlore.dev>
In-Reply-To: <137729@nixpkgs.nixlore.dev>
References: <137729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137729#issuecomment-918863408
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137729` at b4d780dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
