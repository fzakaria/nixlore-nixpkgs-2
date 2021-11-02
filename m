From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Tue, 02 Nov 2021 10:59:56 +0000
Message-ID: <143272.c957333121@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-957333121
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The clock issue can be workaround by setting `services.xserver.desktopManager.plasma5.runUsingSystemd = true` since [plasma-workspace: fix systemd unit detection and `plasma5.runUsingSystemd` #144098](https://github.com/NixOS/nixpkgs/pull/144098) which is already in `master`.

This fix didn't work for me. The clock is still broken in exactly the same way as reported in this bug.
Even after logging into fresh user. (Again, I'm on Wayland)
