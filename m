From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Fri, 18 Sep 2020 05:43:16 +0000
Message-ID: <98030.c694665713@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-694665713
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, that worked.
I'm just supporting Linux/X11 at the moment as I don't have easy access to the other targets. I may look into a BSD VM given time.

The only remaining issue is the pkconfig/raylib.pc file.
Is this a case where I need to re-create the raylib.pc file, like [mesa](https://github.com/NixOS/nixpkgs/blob/ec9cf578e56ff7c3045878f86506338b0112777d/pkgs/development/libraries/mesa/stubs.nix#L23) does?
