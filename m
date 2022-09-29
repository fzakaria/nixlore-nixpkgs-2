From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Thu, 29 Sep 2022 18:55:46 +0000
Message-ID: <193533.c1262688607@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1262688607
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could either of you run `nix build github:lilyinstarlight/nixpkgs/fix/nodepackages-darwin-v2#bitwarden-cli` on darwin to see if nodejs and bitwarden-cli build with just the xcodebuild patch?

That branch is effectively @winterqt's suggestion above, but I don't have a Mac to test it on
