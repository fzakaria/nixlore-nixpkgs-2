From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcHEAD can not be built on aarch64-linux
Date: Sun, 24 May 2020 08:35:07 +0000
Message-ID: <88738.c633198288@nixpkgs.nixlore.dev>
In-Reply-To: <88738@nixpkgs.nixlore.dev>
References: <88738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88738#issuecomment-633198288
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as Could you look through the old PRs that are updating the GHC derivations here on github?

Most of them are sent by a single person, but I forget what his handle is.  If you cc him here, he might have a good idea about how to fix it.  (Although I don't know if he is an aarch64 user.)

@L-as for what it's worth, I don't think many people care about ghcHEAD, because many packages end up being incompatible with it.  I've personally never met someone that often uses ghcHEAD and is not a GHC hacker.  I don't think this ghcHEAD derivation is generally considered high-priority here in nixpkgs.

----------------------------------

Also, cc @Ericson2314 (I think you do a lot of cross compilation stuff?
