From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockatrice: 2.7.5 -> 2.8.0
Date: Mon, 08 Feb 2021 14:04:15 +0000
Message-ID: <112398.c775172603@nixpkgs.nixlore.dev>
In-Reply-To: <112398@nixpkgs.nixlore.dev>
References: <112398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112398#issuecomment-775172603
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112398` at bcc974f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cockatrice <https://gist.github.com/a17122383dd2c3e9272dd188c0af24ba>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/cockatrice/default.nix:25:5:
```
   |
25 |     license = lib.licenses.gpl2;
   |     ^
```
