From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgx: init at unstable-2021-03-13
Date: Sat, 13 Mar 2021 21:04:44 +0000
Message-ID: <116244.c798785625@nixpkgs.nixlore.dev>
In-Reply-To: <116244@nixpkgs.nixlore.dev>
References: <116244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116244#issuecomment-798785625
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116244` at f51ab134 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kgx <https://gist.github.com/0064d8201085d4fd4820a5252112b030>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/terminal-emulators/kgx/default.nix:70:5:
```
   |
70 |     license = licenses.gpl3;
   |     ^
```
