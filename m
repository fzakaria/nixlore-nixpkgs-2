From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcstatus: 6.0.0 -> 6.1.0
Date: Sat, 19 Jun 2021 03:19:11 +0000
Message-ID: <127414.c864347705@nixpkgs.nixlore.dev>
In-Reply-To: <127414@nixpkgs.nixlore.dev>
References: <127414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127414#issuecomment-864347705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127414` at ad7bd4de run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  2 packages built successfully:

- python38Packages.mcstatus
- python39Packages.mcstatus

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'dnspython3' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/mcstatus/default.nix:46:0:
```
   |
46 |     description = "Python library for checking the status of Minecraft servers";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
