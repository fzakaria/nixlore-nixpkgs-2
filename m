From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: Fix on Darwin
Date: Thu, 08 Sep 2022 22:35:23 +0000
Message-ID: <190390.c1241304789@nixpkgs.nixlore.dev>
In-Reply-To: <190390@nixpkgs.nixlore.dev>
References: <190390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190390#issuecomment-1241304789
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 190390` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 190390` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- SDL_compat
- dosbox
- keen4
- open-watcom-v2
- open-watcom-v2-unwrapped
- rott
- rott-shareware

---

`dosbox` launches on both. `open-watcom-v2` builds on Darwin but is broken & tests fail, but that's unrelated to SDL_compat: just an upstream change I noticed and can patch now that `dosbox` works again.
