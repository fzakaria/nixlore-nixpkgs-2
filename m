From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: 2.12.8 -> 2.12.9
Date: Thu, 18 Feb 2021 06:20:26 +0000
Message-ID: <113550.c781087412@nixpkgs.nixlore.dev>
In-Reply-To: <113550@nixpkgs.nixlore.dev>
References: <113550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113550#issuecomment-781087412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113550` at beb26179 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- argo <https://gist.github.com/da21dddf10ad47286e48a9ca2b1973ed>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/argo/default.nix:46:3:
```
   |
46 |   buildFlagsArray = ''
   |   ^
```
