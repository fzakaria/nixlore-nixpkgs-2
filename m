From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.7.1 -> 1.7.2
Date: Wed, 05 May 2021 13:13:43 +0000
Message-ID: <121792.r652288062@nixpkgs.nixlore.dev>
In-Reply-To: <121792@nixpkgs.nixlore.dev>
References: <121792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121792#pullrequestreview-652288062
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The dependency on websockets was removed in 1.4.0 in favor of aiohttp: https://github.com/Rapptz/discord.py/commit/b8154e365ff584438a8d42354e56881e550bb72e#diff-4d7c51b1efe9043e44439a949dfd92e5827321b34082903477fd04876edb7552
