From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcstatus: 5.2.0 -> 6.0.0
Date: Fri, 04 Jun 2021 10:31:33 +0000
Message-ID: <125644.c854603610@nixpkgs.nixlore.dev>
In-Reply-To: <125644@nixpkgs.nixlore.dev>
References: <125644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125644#issuecomment-854603610
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125644` at 637c61c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant <https://gist.github.com/4f0191d4706dd8e50fc33490ef909f77>
- python38Packages.aioguardian <https://gist.github.com/d3632837aec2da1f4f03c5218fd66838>

  6 packages built successfully:

- python38Packages.asyncio-dgram
- python38Packages.mcstatus
- python38Packages.pywizlight
- python39Packages.asyncio-dgram
- python39Packages.mcstatus
- python39Packages.pywizlight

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
