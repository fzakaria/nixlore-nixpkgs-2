From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: hide darwin jobs in hydra-report.hs
Date: Sun, 26 Mar 2023 12:08:27 +0000
Message-ID: <223042.c1484077340@nixpkgs.nixlore.dev>
In-Reply-To: <223042@nixpkgs.nixlore.dev>
References: <223042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223042#issuecomment-1484077340
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I this case a nixpkgs commit was used that doesn't pass the darwin channel blockers, as `nix` is transitively broken.
Some sort of combined channel might have been helpful for avoiding the breakage in this one, though I guess that's not even the point of this PR.
I recall @domenkozar having ideas about the channels, and he also manages the [macOS collective](https://opencollective.com/nix-macos) so I'm curious if he has any input, if I may ask.
