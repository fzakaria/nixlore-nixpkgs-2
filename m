From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse: errors while starting up on aarch64
Date: Sun, 30 Jul 2023 19:20:30 +0000
Message-ID: <245024.c1657246273@nixpkgs.nixlore.dev>
In-Reply-To: <245024@nixpkgs.nixlore.dev>
References: <245024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245024#issuecomment-1657246273
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @yu-re-ka, thanks for checking in.

I just deleted ClickHouse's data directory at `/var/lib/clickhouse/` and started ClickHouse without Plausible. ~It starts up just fine. Only when I start Plausible as well, the errors start occurring. The errors persist if I stop Plausible but keep the data directory, even after restarting ClickHouse.~

It only starts spitting errors after a ~2 minutes for me.
