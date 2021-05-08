From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Sat, 08 May 2021 20:05:25 +0000
Message-ID: <122130.c835493258@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-835493258
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since cross-compilation doesn't work with workarounds still, I wouldn't recommend it for "general" testing purposes. It is usable, though, when you compare in a before/after situation.

Right now when I cross-compile an SD image or ISO image I use my [cross-system](https://github.com/samueldr/cross-system) repository. It assumes either `--arg pkgs` to be used, or `<nixpkgs>` to resolve to the Nixpkgs you want to test.

I assume that, for now, waiting on a build will be easier, and more valuable.
