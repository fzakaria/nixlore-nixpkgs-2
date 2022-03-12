From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file-roller: 3.40.0 -> 3.41.90
Date: Sat, 12 Mar 2022 10:54:02 +0000
Message-ID: <163814.c1065861644@nixpkgs.nixlore.dev>
In-Reply-To: <163814@nixpkgs.nixlore.dev>
References: <163814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163814#issuecomment-1065861644
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change log: https://gitlab.gnome.org/GNOME/file-roller/-/compare/3.40.0...3.41.90

This breaks `pantheon.file-roller` and it should be okay to just drop all elementary specific stuff and alias `pantheon.file-roller` to the vanilla one.

[NEWS](https://gitlab.gnome.org/GNOME/file-roller/-/blob/3.41.90/NEWS) says this is a beta release, are there anything that motivates you to bump this package now? (Otherwise this should already be part of #160343)
