From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Sun, 30 Oct 2022 12:35:18 +0000
Message-ID: <179406.c1296247305@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1296247305
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have pushed a bunch of darwin fixes. Squash as you see fit.

With these I get no new `nixpkgs-review` failures on macos 10.15 & nixos x86_64 apart from `t-rex`.

I do worry a little bit about the expansion of dependencies in this PR though - both from a closure-size point of view and how it makes breakage for niche-platforms more likely.
