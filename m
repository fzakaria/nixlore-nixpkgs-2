From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Mon, 01 Mar 2021 00:37:59 +0000
Message-ID: <114710.c787561183@nixpkgs.nixlore.dev>
In-Reply-To: <114710@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#issuecomment-787561183
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114710` at b936d598 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dwarf-fortress-packages.dwarf-therapist-original <https://gist.github.com/d1a2dbce7b96e2d3e8c4715c163ab512>

--------

Result of `nixpkgs-review pr 114710` at b936d598 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- dwarf-fortress (dwarf-fortress-packages.dwarf-fortress ,dwarf-fortress-packages.dwarf-fortress_0_47_05)
- dwarf-fortress-packages.dwarf-fortress-full <https://gist.github.com/5744877cd89a9b63e86fad38fa20ed4f>
- dwarf-fortress-packages.dwarf-fortress-original <https://gist.github.com/246df24ca513f04879fc09703ee124de>
- dwarf-fortress-packages.dwarf-fortress_0_43_05
- dwarf-fortress-packages.dwarf-fortress_0_44_05
- dwarf-fortress-packages.dwarf-fortress_0_44_09
- dwarf-fortress-packages.dwarf-fortress_0_44_10
- dwarf-fortress-packages.dwarf-fortress_0_44_11
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_01
- dwarf-fortress-packages.dwarf-fortress_0_47_02
- dwarf-fortress-packages.dwarf-fortress_0_47_04
- dwarf-therapist <https://gist.github.com/b81cd02105d0dc26aa228ec618b42118> (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original <https://gist.github.com/591225f63de6d0614b6a1b0ee129463f>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/dwarf-fortress/game.nix:54:3:
```
   |
54 |   installPhase = ''
   |   ^
```
