From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.34.1 -> 0.35.1
Date: Sun, 28 Feb 2021 11:22:52 +0000
Message-ID: <114638.c787436378@nixpkgs.nixlore.dev>
In-Reply-To: <114638@nixpkgs.nixlore.dev>
References: <114638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114638#issuecomment-787436378
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114638` at c75fd03b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dnsproxy <https://gist.github.com/38a6bdb8c0aaebe8c5d3ce800eb2155a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/dnsproxy/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
