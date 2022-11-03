From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qca-qt5_2_3_2: drop
Date: Thu, 03 Nov 2022 23:26:45 +0000
Message-ID: <197310.c1302786698@nixpkgs.nixlore.dev>
In-Reply-To: <197310@nixpkgs.nixlore.dev>
References: <197310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197310#issuecomment-1302786698
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also drop the file then. Actually, you might be able to just revert 252458b9c556a31c5c52f3e9ead169ef49e38d29.

This was introduced in #168506, but a search with `git log -p -Gqca-qt5_2_3_2` does not show that it was ever used in nixpkgs.

cc @ttuegel @willcohen
