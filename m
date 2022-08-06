From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] obsidian: 0.14.6 -> 0.15.9
Date: Sat, 06 Aug 2022 23:24:20 +0000
Message-ID: <184199.c1207297288@nixpkgs.nixlore.dev>
In-Reply-To: <184199@nixpkgs.nixlore.dev>
References: <184199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184199#issuecomment-1207297288
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.

I'm no electron expert (and not the maintainer of this package) but it's possible it's confused by the way we hijack the app's `asar` and use it against our own (maintained) electron.
