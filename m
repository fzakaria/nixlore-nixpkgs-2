From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sozu: 0.11.50 -> 0.11.56
Date: Tue, 09 Mar 2021 20:03:11 +0000
Message-ID: <115598.c794384295@nixpkgs.nixlore.dev>
In-Reply-To: <115598@nixpkgs.nixlore.dev>
References: <115598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115598#issuecomment-794384295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115598` at 6413830c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sozu <https://gist.github.com/072f14e625869c57d496a4f93041ef30>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/sozu/default.nix:23:5:
```
   |
23 |     license = licenses.agpl3;
   |     ^
```
