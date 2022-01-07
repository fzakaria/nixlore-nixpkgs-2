From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: switch to fetchFromGitHub
Date: Fri, 07 Jan 2022 16:54:04 +0000
Message-ID: <153862.c1007565847@nixpkgs.nixlore.dev>
In-Reply-To: <153862@nixpkgs.nixlore.dev>
References: <153862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153862#issuecomment-1007565847
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to cabal2nix-unstable will be overriden the next time we run the automatic update script. Unless you want to teach cabal2nix to generate fetchFromGitHub sources, I would ask you to remove the change on that package from this PR.
