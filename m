From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamecube-tools: 1.0.2 -> 1.0.4
Date: Sat, 19 Jun 2021 09:15:02 +0000
Message-ID: <127298.c864380433@nixpkgs.nixlore.dev>
In-Reply-To: <127298@nixpkgs.nixlore.dev>
References: <127298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127298#issuecomment-864380433
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127298` at d37cd94a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gamecube-tools

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/gamecube-tools/default.nix:21:5:
```
   |
21 |     license = licenses.gpl2;
   |     ^
```
