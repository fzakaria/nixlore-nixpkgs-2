From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Tue, 30 Aug 2022 12:11:22 +0000
Message-ID: <162562.c1231580179@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1231580179
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After adding `libkrb5` and `keyutils` to steam, with 3.11.39, I tested several native and proton games, they all worked without any further issue.

FWIW this also works on sway. `/tmp/.X11-unix` is owned by root, so that must be chowned first.
