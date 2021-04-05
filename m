From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krankerl: init at 0.13.0
Date: Mon, 05 Apr 2021 16:58:14 +0000
Message-ID: <118582.c813503614@nixpkgs.nixlore.dev>
In-Reply-To: <118582@nixpkgs.nixlore.dev>
References: <118582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118582#issuecomment-813503614
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118582` at dcc4753d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- krankerl

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/krankerl/default.nix:44:5:
```
   |
44 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 118582` at dcc4753d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- krankerl
