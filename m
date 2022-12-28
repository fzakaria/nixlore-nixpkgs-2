From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Wed, 28 Dec 2022 13:54:19 +0000
Message-ID: <208020.c1366669564@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1366669564
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To everyone who doesn't care about the set of systems, I 100% agree, but that's a problem to be fixed in Nix itself, not in Nixpkgs. The flakes schema requires us to think about the set of systems. If you disagree with this design choice, help out with https://github.com/NixOS/nix instead of papering over it with hacks like this.
