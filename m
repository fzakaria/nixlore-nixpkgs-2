From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.2 -> 6.3
Date: Wed, 19 Jan 2022 15:40:38 +0000
Message-ID: <155659.c1016593390@nixpkgs.nixlore.dev>
In-Reply-To: <155659@nixpkgs.nixlore.dev>
References: <155659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155659#issuecomment-1016593390
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing a scary cascade of rebuilds (`ncurses` -> `llvm` -> `rust` -> ...), and I think I'm going to be waiting for this `nixpkgs-review` for a very long time. `ncurses` is famously very stable, so I don't think this will break anything, but PR'ing to `staging` nonetheless.
