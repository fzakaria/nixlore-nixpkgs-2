From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Tue, 25 May 2021 22:44:31 +0000
Message-ID: <124237.c848317168@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#issuecomment-848317168
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the bug got into nixos-unstable (EDIT). Would this have been prevented if the CI would use it's build result to test build itself (so two consecutive rebuilds) because it seems like this doesn't happen from a clean state.
