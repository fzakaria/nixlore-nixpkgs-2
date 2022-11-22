From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 2.4.0 -> 2.4.1
Date: Tue, 22 Nov 2022 18:51:08 +0000
Message-ID: <202271.r1190621846@nixpkgs.nixlore.dev>
In-Reply-To: <202271@nixpkgs.nixlore.dev>
References: <202271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202271#pullrequestreview-1190621846
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 202271` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- audacious (audaciousQt5)
- audacious-plugins
- gjay
- libsidplayfp
- qmplay2
- sidplayfp

Audio playback tested via sidplayfp.

Only commit in this is a memory leak fix & affected package count is small, seems fine for backport to me: https://github.com/libsidplayfp/libsidplayfp/commit/95d5008b7d738cc94220e9ce7a9c903987ba1f3e

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
