From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-cacher-ng: 3.5 -> 3.6
Date: Tue, 09 Feb 2021 22:00:38 +0000
Message-ID: <112588.c776272351@nixpkgs.nixlore.dev>
In-Reply-To: <112588@nixpkgs.nixlore.dev>
References: <112588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112588#issuecomment-776272351
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112588` at 73bb0589 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- apt-cacher-ng <https://gist.github.com/816bd36868232f27efe80ee20b3efa84>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/http/apt-cacher-ng/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
