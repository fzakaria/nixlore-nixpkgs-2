From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux term info isn't defined on mac, so default tmux package has unexpected behavior
Date: Fri, 02 Dec 2022 23:41:57 +0000
Message-ID: <204144.c1335963127@nixpkgs.nixlore.dev>
In-Reply-To: <204144@nixpkgs.nixlore.dev>
References: <204144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204144#issuecomment-1335963127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats only a problem with tools linking against a very old ncurses but macos is using that. Just point ``TERMINFO_DIRS`` to the ncurses terminfo dir by nixpkgs. Unfortunately we cannot solve this on a package level. We could compile tmux on macos with the older term.
