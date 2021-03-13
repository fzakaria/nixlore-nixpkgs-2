From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettercap: 2.29 -> 2.30
Date: Sat, 13 Mar 2021 02:30:06 +0000
Message-ID: <116127.c797851328@nixpkgs.nixlore.dev>
In-Reply-To: <116127@nixpkgs.nixlore.dev>
References: <116127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116127#issuecomment-797851328
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116127` at 800879e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bettercap <https://gist.github.com/d882c4129193bd8ef94779e8b46e99f4>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/bettercap/default.nix:36:5:
```
   |
36 |     license = with licenses; gpl3;
   |     ^
```
