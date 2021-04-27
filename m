From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-cacher-ng: 3.6.1 -> 3.6.3
Date: Tue, 27 Apr 2021 15:26:44 +0000
Message-ID: <120875.c827698353@nixpkgs.nixlore.dev>
In-Reply-To: <120875@nixpkgs.nixlore.dev>
References: <120875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120875#issuecomment-827698353
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120875` at 8084dcd4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- apt-cacher-ng

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/http/apt-cacher-ng/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
