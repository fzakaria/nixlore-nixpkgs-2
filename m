From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: add lxml dependency
Date: Tue, 16 Aug 2022 22:53:18 +0000
Message-ID: <186868.c1217250133@nixpkgs.nixlore.dev>
In-Reply-To: <186868@nixpkgs.nixlore.dev>
References: <186868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186868#issuecomment-1217250133
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first is just a bug. `OviHybrid` was [removed](https://github.com/ArduPilot/MAVProxy/commit/bc6196d840146d317e04ec15bd725e01b34619ec) a few years ago but the default value for `--service` wasn't updated.

I cannot reproduce the second failure.
