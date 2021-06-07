From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bshapr: 0.12 -> 0.13
Date: Mon, 07 Jun 2021 00:16:28 +0000
Message-ID: <126022.c855489010@nixpkgs.nixlore.dev>
In-Reply-To: <126022@nixpkgs.nixlore.dev>
References: <126022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126022#issuecomment-855489010
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126022` at e6a3c39a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bshapr

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bshapr/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126022` at e6a3c39a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bshapr
