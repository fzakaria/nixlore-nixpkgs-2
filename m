From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawterm: macosx metal support
Date: Tue, 22 Aug 2023 18:11:52 +0000
Message-ID: <249229.c1688684691@nixpkgs.nixlore.dev>
In-Reply-To: <249229@nixpkgs.nixlore.dev>
References: <249229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249229#issuecomment-1688684691
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So while the new drawterm metal graphical backend is a lot easier to build using just the tools in nixpkgs, the minimum osx requirement seems to cause issues for more outdated x86-64 darwin builders. After looking myself and asking on element if there was some way to mark the minimum supported osx version for the specific package, I came up with no solutions. One could mark it as broken on darwin-x86-64, since the arm64 macs only ship with at least the minimum supported system version, but that feels incorrect.

Either way, packaging this continues to prove more complicated then anticipated. Closing this for now.
