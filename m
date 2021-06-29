From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: refactor
Date: Tue, 29 Jun 2021 17:55:04 +0000
Message-ID: <128584.c870798842@nixpkgs.nixlore.dev>
In-Reply-To: <128584@nixpkgs.nixlore.dev>
References: <128584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128584#issuecomment-870798842
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128584` at b1ada8bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- dwarf-fortress (dwarf-fortress-packages.dwarf-fortress ,dwarf-fortress-packages.dwarf-fortress_0_47_04)
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-fortress-packages.dwarf-fortress_0_43_05
- dwarf-fortress-packages.dwarf-fortress_0_44_05
- dwarf-fortress-packages.dwarf-fortress_0_44_09
- dwarf-fortress-packages.dwarf-fortress_0_44_10
- dwarf-fortress-packages.dwarf-fortress_0_44_11
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_01
- dwarf-fortress-packages.dwarf-fortress_0_47_02
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/games/dwarf-fortress/wrapper/default.nix:118:3:
```
    |
118 |   buildCommand = ''
    |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/dwarf-fortress/wrapper/default.nix:118:3:
```
    |
118 |   buildCommand = ''
    |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix:31:3:
```
   |
31 |   buildCommand = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix:31:3:
```
   |
31 |   buildCommand = ''
   |   ^
```
