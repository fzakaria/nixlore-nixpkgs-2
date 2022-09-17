From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: 1.2.52 -> 1.2.56
Date: Sat, 17 Sep 2022 16:12:27 +0000
Message-ID: <191600.r1111449955@nixpkgs.nixlore.dev>
In-Reply-To: <191600@nixpkgs.nixlore.dev>
References: <191600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191600#pullrequestreview-1111449955
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 191600` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- SDL_compat
- dosbox
- keen4
- open-watcom-v2
- open-watcom-v2-unwrapped
- openxcom
- rott
- rott-shareware

---

Result of `nixpkgs-review pr 191600` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- SDL_compat
- dosbox
- open-watcom-v2
- open-watcom-v2-unwrapped
- rott
- rott-shareware

---

DOSBox launches on both and keen4 on Linux, LGTM.

Edit: Missing openxcom, it also launches but to a black screen and any key input quits the application. Also happens on master, so I assume I may be missing game assets.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
