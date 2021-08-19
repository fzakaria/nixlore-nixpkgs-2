From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: 3.12.1 -> 3.12.2
Date: Thu, 19 Aug 2021 01:13:46 +0000
Message-ID: <134592.c901533632@nixpkgs.nixlore.dev>
In-Reply-To: <134592@nixpkgs.nixlore.dev>
References: <134592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134592#issuecomment-901533632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134592` at d1372ea5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sqlitebrowser

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/database/sqlitebrowser/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
