From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Mon, 22 Mar 2021 15:15:35 +0000
Message-ID: <116826.c804142512@nixpkgs.nixlore.dev>
In-Reply-To: <116826@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#issuecomment-804142512
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the libftdi1 refactoring & bump, didn't expect it to cause so many rebuilds. I'll move it to a separate PR where it can be reviewed on its own.

Edit: Result of `nixpkgs-review pr 116826` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- audacious
- gjay
- libexsid
- libsidplayfp
- qmplay2
- sidplayfp

Looks much better :sweat_smile:.
