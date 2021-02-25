From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Spotifyd rust packages
Date: Thu, 25 Feb 2021 03:29:18 +0000
Message-ID: <114309.c785549932@nixpkgs.nixlore.dev>
In-Reply-To: <114309@nixpkgs.nixlore.dev>
References: <114309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114309#issuecomment-785549932
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114309` at dcccf49c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- spotifyd <https://gist.github.com/48410f3bc6f76b366563b5683bd94a6b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/spotifyd/default.nix:42:5:
```
   |
42 |     license = with licenses; [ gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 114309` at dcccf49c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- spotifyd <https://gist.github.com/6e2518251da7450a4029e38d33397da8>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/spotifyd/default.nix:42:5:
```
   |
42 |     license = with licenses; [ gpl3 ];
   |     ^
```
