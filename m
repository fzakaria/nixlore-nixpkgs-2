From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.14.1 -> 0.14.2
Date: Tue, 03 Nov 2020 23:39:51 +0000
Message-ID: <102199.c721431477@nixpkgs.nixlore.dev>
In-Reply-To: <102199@nixpkgs.nixlore.dev>
References: <102199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102199#issuecomment-721431477
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my system to this version and it broke my `net` panel as it is unable to find `ethtool`. The update also doesn't look like as minor as semver suggests: https://github.com/greshake/i3status-rust/compare/v0.14.1...v0.14.2

I would recommend reverting it on 20.09 as this is likely to break *stable* setups.
