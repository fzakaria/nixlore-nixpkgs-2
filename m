From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_ASHMEM=y, CONFIG_ANDROID=y
Date: Sun, 02 Jan 2022 06:49:59 +0000
Message-ID: <145768.c1003672392@nixpkgs.nixlore.dev>
In-Reply-To: <145768@nixpkgs.nixlore.dev>
References: <145768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145768#issuecomment-1003672392
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That check was copied from Anbox, if I recall correctly. But, it should work on other linuxPackages, most of them are above 5.0. This patch hasn't made it into unstable, yet. It's currently in staging. Waydroid used to work on unstable with xanmod, but it was broken by https://github.com/NixOS/nixpkgs/commit/de06c5e8e8191c7ba837da6ce45fc81080640778.
