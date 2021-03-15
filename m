From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bschaffl: 1.4.4 -> 1.4.6
Date: Mon, 15 Mar 2021 10:08:20 +0000
Message-ID: <116394.c799293120@nixpkgs.nixlore.dev>
In-Reply-To: <116394@nixpkgs.nixlore.dev>
References: <116394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116394#issuecomment-799293120
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116394` at 17f36582 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bschaffl <https://gist.github.com/0f4e0f1e25dfca15d48b7d2978567a32>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bschaffl/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
