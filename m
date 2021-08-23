From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Mon, 23 Aug 2021 02:08:05 +0000
Message-ID: <131618.c903389375@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-903389375
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the failures with the chronyd et al failures and they are likely not related.
timesyncd is part of the systemd preset https://github.com/systemd/systemd/blob/c37e0100d834d1f8a5bdf5367f1a74a4ebb9e1be/presets/90-systemd.preset#L19
So it seems systemd will try to timesync by default. (looking at the commit history, it doesn't seem to be a recent change).
I'm just putting this here in case it might be useful for someone else.
