From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Tue, 27 Feb 2024 13:18:29 +0000
Message-ID: <253717.c1966534016@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#issuecomment-1966534016
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've considered it @totoroot, but I won't be opening a Nixpkgs PR for Gossip.

The problem I keep running into with maintaining low-use/minimal-interest packages in Nixpkgs is that it takes a very long time to get version bump PRs merged. In short, it can take months.

While waiting for the PR to get merged, I take on additional overhead in order to use the updated package. My currrent strategy is to maintain a copy of the package in my own Nix flake and then use that copy instead of the one in Nixpkgs. So, from my point of view, why not just maintain packages in my own Nix flake and just forget about contributing such packages to Nixpkgs altogether?

I haven't seen enough interest in running Gossip on NixOS, to convince me that maintaining it in Nixpkgs is worth the effort.

The few who want to run Gossip on NixOS can use my package at https://github.com/emmanuelrosa/erosanix/tree/master/pkgs/gossip

That package is based on upstream's .deb package, and is therefore much easier for me to maintain than the one built from source.
