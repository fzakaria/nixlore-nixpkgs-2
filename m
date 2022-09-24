From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Pantheon: libsoup_3 build fixes
Date: Sat, 24 Sep 2022 16:46:04 +0000
Message-ID: <192174.c1257011432@nixpkgs.nixlore.dev>
In-Reply-To: <192174@nixpkgs.nixlore.dev>
References: <192174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192174#issuecomment-1257011432
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no, not that briefly tested, some more issues came up to me:

- [x] ~~The terminal freezes when trying to close the terminal with the close button (you can still close the terminal with Ctrl+D)~~ Patched it ourselves https://github.com/NixOS/nixpkgs/pull/192910
- [x] ~~The dock only shows pinned apps and does not shows other running apps~~ https://bugs.launchpad.net/ubuntu/+source/libwnck3/+bug/1990263 fixed in `gnome` branch
