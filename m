From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacks: 2.55 -> 2.59
Date: Mon, 23 Aug 2021 16:50:03 +0000
Message-ID: <135212.c903942462@nixpkgs.nixlore.dev>
In-Reply-To: <135212@nixpkgs.nixlore.dev>
References: <135212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135212#issuecomment-903942462
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135212` at 67c1256d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stacks

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/biology/stacks/default.nix:17:5:
```
   |
17 |     license = lib.licenses.gpl3;
   |     ^
```
