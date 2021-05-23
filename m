From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpt123: 0.5.8 -> 0.5.9
Date: Sun, 23 May 2021 05:09:56 +0000
Message-ID: <124100.c846503249@nixpkgs.nixlore.dev>
In-Reply-To: <124100@nixpkgs.nixlore.dev>
References: <124100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124100#issuecomment-846503249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124100` at e65fe545 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- audacious (audaciousQt5)
- gjay
- openmpt123

--------

Result of `nixpkgs-review pr 124100` at e65fe545 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- audacious (audaciousQt5)
- gjay
- openmpt123

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/openmpt123/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
