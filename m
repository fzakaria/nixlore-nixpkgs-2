From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Thu, 15 Jul 2021 00:09:10 +0000
Message-ID: <121345.c880290514@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#issuecomment-880290514
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Not pushed) Tried rebasing on #127389, but the upgrade to 5.22.3 does not seem to fix the notifications issue. Night color untested.

~~Side-note: the issue might be different than the one for plasma5 on wayland, in the end. When reworking the `kwinrc` changes, I saw that by having the `Placement=Maximizing` value removed the notifications were not maximized (duh?). So it looks like part of the issue is that the notifications are being maximized by that config, and that *something* that would normally make them not maximized doesn't work with the current packaging.~~
