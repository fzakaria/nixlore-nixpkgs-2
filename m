From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.8.1 -> 0.8.2
Date: Fri, 19 Feb 2021 16:01:05 +0000
Message-ID: <113698.c782168365@nixpkgs.nixlore.dev>
In-Reply-To: <113698@nixpkgs.nixlore.dev>
References: <113698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113698#issuecomment-782168365
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113698` at 8fbe61b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fluxcd <https://gist.github.com/62fec95bc7f32e33351125c45de52f2b>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/fluxcd/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 113698` at 8fbe61b9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fluxcd <https://gist.github.com/1d34eab162eb5a306b50cd07600e0f9b>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/fluxcd/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];
   |   ^
```
