From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.7.4 -> 5.0.7
Date: Thu, 15 Jun 2023 12:24:21 +0000
Message-ID: <237122.c1592947222@nixpkgs.nixlore.dev>
In-Reply-To: <237122@nixpkgs.nixlore.dev>
References: <237122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237122#issuecomment-1592947222
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I understand the error. `app.asar.unpacked/node_modules/better-sqlite3/build/node_gyp_bins/python3` points to `/usr/bin/python3`, which doesn't exist.
