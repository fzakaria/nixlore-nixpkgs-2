From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight: 4.2 -> 4.3
Date: Sun, 28 Feb 2021 09:55:25 +0000
Message-ID: <114631.c787426048@nixpkgs.nixlore.dev>
In-Reply-To: <114631@nixpkgs.nixlore.dev>
References: <114631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114631#issuecomment-787426048
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114631` at d07b0ca3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clight <https://gist.github.com/b4b9e81b57370368ac1b991fa31c8e95>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clight/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
