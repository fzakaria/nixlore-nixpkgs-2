From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrogen: 1.0.1 -> 1.0.2
Date: Thu, 15 Apr 2021 08:44:10 +0000
Message-ID: <119500.c820240730@nixpkgs.nixlore.dev>
In-Reply-To: <119500@nixpkgs.nixlore.dev>
References: <119500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119500#issuecomment-820240730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119500` at 288f7bb5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydrogen

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/hydrogen/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
