From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build with fmt10
Date: Thu, 29 Jun 2023 20:42:01 +0000
Message-ID: <240582.c1613784578@nixpkgs.nixlore.dev>
In-Reply-To: <240582@nixpkgs.nixlore.dev>
References: <240582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240582#issuecomment-1613784578
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it was fixed by https://github.com/NixOS/nixpkgs/pull/240270. Kodi is building fine on unstable [hydra.nixos.org/build/226001873](https://hydra.nixos.org/build/226001873)

meh, it's not in nixos-unstable yet :/ I hate these branches... Thanks for the pointer!

Regardless of the current workaround, this built just fine and appears to work for nixos-unstable (with fmt10 still); will rebase to master and if it also builds I'd say we can merge anyway for the next time spdlog gets updated?
EDIT: since there's less rush though perhaps wait for upstream PR to get merged first
