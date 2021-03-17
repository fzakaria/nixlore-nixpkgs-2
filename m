From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-hydra: 9.1 -> 9.2
Date: Wed, 17 Mar 2021 19:32:45 +0000
Message-ID: <116658.c801353601@nixpkgs.nixlore.dev>
In-Reply-To: <116658@nixpkgs.nixlore.dev>
References: <116658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116658#issuecomment-801353601
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116658` at 7e066ad2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- thc-hydra <https://gist.github.com/7f9ad8ff6c0e9e054ee525be4a51cd77>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/thc-hydra/default.nix:44:5:
```
   |
44 |     license = licenses.agpl3;
   |     ^
```
