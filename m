From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafana: 8.0.1 -> 8.0.2
Date: Tue, 15 Jun 2021 12:35:38 +0000
Message-ID: <126928.c861460731@nixpkgs.nixlore.dev>
In-Reply-To: <126928@nixpkgs.nixlore.dev>
References: <126928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126928#issuecomment-861460731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126928` at 36b379bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grafana

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/grafana/default.nix:64:5:
```
   |
64 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126928` at 57540933 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grafana

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/grafana/default.nix:69:5:
```
   |
69 |     license = licenses.agpl3;
   |     ^
```
