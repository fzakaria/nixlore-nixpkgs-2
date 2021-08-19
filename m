From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: 1.4.8 -> 1.4.9
Date: Thu, 19 Aug 2021 03:49:04 +0000
Message-ID: <134582.c901587082@nixpkgs.nixlore.dev>
In-Reply-To: <134582@nixpkgs.nixlore.dev>
References: <134582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134582#issuecomment-901587082
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134582` at 15355101 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sngrep

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sniffers/sngrep/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
