From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] casync: 2-219-ga8f6c84 -> 2-219-ga8f6c84
Date: Wed, 17 Feb 2021 14:08:13 +0000
Message-ID: <113398.c780580597@nixpkgs.nixlore.dev>
In-Reply-To: <113398@nixpkgs.nixlore.dev>
References: <113398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113398#issuecomment-780580597
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113398` at 8b6562bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- casync <https://gist.github.com/3632b39558ef78d80c5d35143fbe144f>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sync/casync/default.nix:61:5:
```
   |
61 |     license = licenses.lgpl21;
   |     ^
```
