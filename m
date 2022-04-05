From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-21.11] firefox{,-bin}: 98.0.2 -> 99.0; firefox-esr: 91.7.1esr -> 91.8.0esr; rust-cbindgen: 0.20 -> 0.21
Date: Tue, 05 Apr 2022 23:15:43 +0000
Message-ID: <167436.c1089506361@nixpkgs.nixlore.dev>
In-Reply-To: <167436@nixpkgs.nixlore.dev>
References: <167436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167436#issuecomment-1089506361
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires nss 3.76. Bumped to 3.76.1. Can't cherry-pick as 3.76.1 was introduced in the nss/nss_latest split.
