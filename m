From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: symlink unsymlinked binaries from -unwrapped
Date: Wed, 10 Aug 2022 08:19:02 +0000
Message-ID: <182385.c1210326213@nixpkgs.nixlore.dev>
In-Reply-To: <182385@nixpkgs.nixlore.dev>
References: <182385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182385#issuecomment-1210326213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arrived at this change while bisecting a timeout on the prusa-slicer build, where it gets stuck running `as` at 100%CPU forever.

https://hydra.nixos.org/build/186156640
