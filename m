From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 8.1.4 -> 8.1.5
Date: Tue, 21 Sep 2021 15:27:02 +0000
Message-ID: <138810.c924099499@nixpkgs.nixlore.dev>
In-Reply-To: <138810@nixpkgs.nixlore.dev>
References: <138810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138810#issuecomment-924099499
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138810` at d321f8ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grafana

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/grafana/default.nix:70:5:
```
   |
70 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 138810` at d321f8ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grafana

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/grafana/default.nix:70:5:
```
   |
70 |     license = licenses.agpl3;
   |     ^
```
