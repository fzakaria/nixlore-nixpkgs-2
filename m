From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettercap: 2.30 -> 2.30.2
Date: Fri, 19 Mar 2021 11:56:00 +0000
Message-ID: <116832.c802781296@nixpkgs.nixlore.dev>
In-Reply-To: <116832@nixpkgs.nixlore.dev>
References: <116832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116832#issuecomment-802781296
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116832` at 835349c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bettercap <https://gist.github.com/8130a825e1db5759dcd43839104fa4fa>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/bettercap/default.nix:36:5:
```
   |
36 |     license = with licenses; gpl3;
   |     ^
```
