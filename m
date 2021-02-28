From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-cacher-ng: 3.6 -> 3.6.1
Date: Sun, 28 Feb 2021 18:10:40 +0000
Message-ID: <114677.c787494975@nixpkgs.nixlore.dev>
In-Reply-To: <114677@nixpkgs.nixlore.dev>
References: <114677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114677#issuecomment-787494975
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114677` at d201c863 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- apt-cacher-ng <https://gist.github.com/b7f78e0aa190093c77398a8bfc75ae35>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/http/apt-cacher-ng/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
