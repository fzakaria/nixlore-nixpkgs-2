From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Tue, 03 Oct 2023 06:55:00 +0000
Message-ID: <258409.r1654467174@nixpkgs.nixlore.dev>
In-Reply-To: <258409@nixpkgs.nixlore.dev>
References: <258409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409#pullrequestreview-1654467174
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First of all: This is great!

It looks like you mostly copied from `generic-v3-cmake.nix`, and the source hashes are also the same. Can you try to remove the `3.x.nix` files and change the attributes to be aliases? I think this should not cause ~a big rebuild~ additional rebuilds.
