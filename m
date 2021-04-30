From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logcheck: 1.3.22 -> 1.3.23
Date: Fri, 30 Apr 2021 20:14:18 +0000
Message-ID: <121319.c830355551@nixpkgs.nixlore.dev>
In-Reply-To: <121319@nixpkgs.nixlore.dev>
References: <121319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121319#issuecomment-830355551
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121319` at d25741e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- logcheck

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/logcheck/default.nix:45:5:
```
   |
45 |     license = licenses.gpl2;
   |     ^
```
