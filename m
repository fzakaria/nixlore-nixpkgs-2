From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] messer-slim: 3.2.1 -> 3.6
Date: Thu, 04 Mar 2021 20:33:01 +0000
Message-ID: <115122.c790921983@nixpkgs.nixlore.dev>
In-Reply-To: <115122@nixpkgs.nixlore.dev>
References: <115122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115122#issuecomment-790921983
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115122` at 12cde5ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- messer-slim <https://gist.github.com/f6985a950d232779a1c8d54ec4fa62af>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/biology/messer-slim/default.nix:20:6:
```
   |
20 |      license = with lib.licenses; [ gpl3 ];
   |      ^
```
