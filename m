From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 5.0-19368 -> 5.0-19870
Date: Sun, 13 Aug 2023 23:02:54 +0000
Message-ID: <248892.r1575910314@nixpkgs.nixlore.dev>
In-Reply-To: <248892@nixpkgs.nixlore.dev>
References: <248892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248892#pullrequestreview-1575910314
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, I just realized that tests for Dolphin version number don't work because `dolphin-emu-nogui --version` no longer lists 19870 as part of a version number. Seems like https://github.com/dolphin-emu/dolphin/commit/2a6f4d879ca79158b92aa84ca63137b86ed4704d may be a reason for the breakage.
