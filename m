From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: greetd's tuigreet needs `/var/cache/tuigreet`
Date: Sat, 18 Nov 2023 20:52:05 +0000
Message-ID: <248323.c1817639106@nixpkgs.nixlore.dev>
In-Reply-To: <248323@nixpkgs.nixlore.dev>
References: <248323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248323#issuecomment-1817639106
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @queezle as greetd module maintainer.

I'm not sure about the best way to fix this. Maybe we can add `CacheDirectory=tuigreet` to the systemd unit of the greed module?
