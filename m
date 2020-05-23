From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Sat, 23 May 2020 23:18:34 +0000
Message-ID: <88610.c633152844@nixpkgs.nixlore.dev>
In-Reply-To: <88610@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#issuecomment-633152844
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair enough. Done in [404041b](https://github.com/NixOS/nixpkgs/commit/404041b20b4db2c176de8db86cabebe4a9d6b10c).

That commit does not look good. Now the binary is called wireguard but you have a symlink for the real name? That's bonkers. Call it wireguard-go, get rid of the binary called wireguard, and call it a day.
