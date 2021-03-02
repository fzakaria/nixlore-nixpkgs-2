From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] privoxy: 3.0.31 -> 3.0.32
Date: Tue, 02 Mar 2021 00:06:04 +0000
Message-ID: <114790.c788416050@nixpkgs.nixlore.dev>
In-Reply-To: <114790@nixpkgs.nixlore.dev>
References: <114790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114790#issuecomment-788416050
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114790` at 7bbebae7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- privoxy <https://gist.github.com/772e404ea470b181d976be747d951905>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/privoxy/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
