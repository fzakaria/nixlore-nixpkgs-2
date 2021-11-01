From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc cross-compiles from i686 don't support LTO? (efibootmgr fails to cross-compile from i686)
Date: Mon, 01 Nov 2021 13:36:27 +0000
Message-ID: <143901.c956240644@nixpkgs.nixlore.dev>
In-Reply-To: <143901@nixpkgs.nixlore.dev>
References: <143901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143901#issuecomment-956240644
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. It sounds like _maybe_ switching on `stdenv.targetPlatform.isi686` is more appropriate, then.

I'm a bit new to Nix, is there a way to force a build from scratch rather than a fetch from cache? The docs are failing me here.
