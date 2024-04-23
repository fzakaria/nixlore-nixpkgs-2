From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Tue, 23 Apr 2024 23:46:41 +0000
Message-ID: <251706.c2073667751@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2073667751
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musjj are you aware of https://github.com/NixOS/nixpkgs/pull/282148?

Based on my superficial understanding of this PR I think `ibus-engines.mozc` on `nixos-unstable` should already be reasonably up to date (although it's under `ibus-engines`, the derivation is a build of google/mozc and has nothing ibus-specific as far as I can tell). In fact, https://github.com/NixOS/nixpkgs/pull/298661 is also open to update mozc to the latest version (2024-03-13).

This PR also proposes packaging the mozc ut dictionary with mozc, which is now redundant with https://github.com/NixOS/nixpkgs/pull/296035.

See https://github.com/NixOS/nixpkgs/pull/296035#issuecomment-2073645462 for why I think this is suboptimal.
