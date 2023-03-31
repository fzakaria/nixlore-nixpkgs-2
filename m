From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Fri, 31 Mar 2023 22:00:23 +0000
Message-ID: <223827.c1492660368@nixpkgs.nixlore.dev>
In-Reply-To: <223827@nixpkgs.nixlore.dev>
References: <223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223827#issuecomment-1492660368
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes hls build, but I probably did things the wrong way, like putting a global override on ghcide deps in Nix code? So fyi this builds: https://github.com/NixOS/nixpkgs/compare/haskell-updates...hercules-ci:nixpkgs:haskell-updates-hls?expand=1

Thank you! I actually do think that a global override is the correct solution, but I would do it differently. otoh, I think we can simply to another hackage bump and starting working on hls 1.10.
