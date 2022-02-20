From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: fix tests on Darwin
Date: Sun, 20 Feb 2022 14:37:08 +0000
Message-ID: <160959.c1046251788@nixpkgs.nixlore.dev>
In-Reply-To: <160959@nixpkgs.nixlore.dev>
References: <160959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160959#issuecomment-1046251788
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no not flaky. For a local build it's fully broken. However for whatever reason these `AF_UNIX` errors don't surface on Hydra. Maybe it's a config difference or multi-user versus single-user installs.
