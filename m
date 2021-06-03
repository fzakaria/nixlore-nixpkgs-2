From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnsdist: 1.5.2 -> 1.7.0
Date: Thu, 03 Jun 2021 10:38:59 +0000
Message-ID: <125474.c853771713@nixpkgs.nixlore.dev>
In-Reply-To: <125474@nixpkgs.nixlore.dev>
References: <125474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125474#issuecomment-853771713
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125474` at 4f022de7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsdist

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/dns/dnsdist/default.nix:49:5:
```
   |
49 |     license = licenses.gpl2;
   |     ^
```
