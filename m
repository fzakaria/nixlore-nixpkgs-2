From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [gnome] Pantheon: drop dark style preference patch part 1
Date: Sun, 13 Mar 2022 04:11:25 +0000
Message-ID: <163828.c1066019775@nixpkgs.nixlore.dev>
In-Reply-To: <163828@nixpkgs.nixlore.dev>
References: <163828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163828#issuecomment-1066019775
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am back :tired_face:

Seems that `io.elementary.settings-daemon.xdg-desktop-portal.service` isn't picked up anymore, i.e. `/etc/systemd/user/io.elementary.settings-daemon.xdg-desktop-portal.service` no longer exist.

And later I found the issue only happens on my https://github.com/bobby285271/test-pantheon flake (there is no such issue when I rebuilt my laptop on 6c85fd053052d9c3073973d127cf22c7b1a8797f)

I marked this PR as ready for review again...

I am actually running `nix run github:bobby285271/test-pantheon --override-input nixpkgs github:NixOS/nixpkgs/pull/163828/head`, is there anything wrong with the flake I use or how I use the flake? :cry:
