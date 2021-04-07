From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: use "pname" instead of "name" in mkDerivation
Date: Wed, 07 Apr 2021 15:35:34 +0000
Message-ID: <118735.c815013329@nixpkgs.nixlore.dev>
In-Reply-To: <118735@nixpkgs.nixlore.dev>
References: <118735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118735#issuecomment-815013329
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118735` at 19b0f562 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- laminar

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/continuous-integration/laminar/default.nix:61:5:
```
   |
61 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/continuous-integration/laminar/default.nix:37:15:
```
   |
37 |   patches = [ ./patches/no-network.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 118735` at 19b0f562 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- laminar
