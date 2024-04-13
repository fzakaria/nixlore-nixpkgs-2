From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Sat, 13 Apr 2024 19:34:39 +0000
Message-ID: <233509.c2053739721@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-2053739721
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think packaging shouldn't be too hard. I ran `tabby` from the linux `.tar.gz` inside the `nix develop` environment and it opened.

There's currently a push against using pre-packaged versions of Electron-based software at #296939, and really, ideally we should be able to compile it from source in a `mkDerivation` (note: NOT in a dev shell with manually run commands) to be maximally reproducible.

Having said that, I think making an exception this time is somewhat justified — Tabby has been very highly requested and it appears that the demand is there to add it to Nixpkgs as quickly as possible. If someone figures out a from-source approach then that would very certainly be welcome, however I'd wager we'd need help from a bonafide Yarn wizard.
