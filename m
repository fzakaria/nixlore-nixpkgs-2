From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Plasma 5.27
Date: Mon, 06 Feb 2023 23:21:10 +0000
Message-ID: <211767.r1286167434@nixpkgs.nixlore.dev>
In-Reply-To: <211767@nixpkgs.nixlore.dev>
References: <211767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211767#pullrequestreview-1286167434
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't apply currently, is still needed on top of yesterday's `nixos-unstable`:

 - https://github.com/NixOS/nixpkgs/blob/f2a2c2dbaabab418702fa2bc39f503a1f6efe59e/pkgs/desktops/plasma-5/kwin/default.nix#L145-L146

(Will likely come back to it soon~ish, once I'm done with the higher priority task.)

* * *

The patch applies mostly to the new file replacing it (the hunk that doesn't isn't there anymore).

Though it is not enough, in the meantime `src/libkwineffects/kwineffects.h` also grew modern C++ usage of ``, and is not one that can *just* be reverted away.
