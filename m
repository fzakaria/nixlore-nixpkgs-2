From: "valencik" <valencik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.90.0 -> 2.90.1
Date: Tue, 29 Sep 2020 00:05:41 +0000
Message-ID: <98982.c700346076@nixpkgs.nixlore.dev>
In-Reply-To: <98982@nixpkgs.nixlore.dev>
References: <98982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98982#issuecomment-700346076
X-GitHub-Login: valencik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that [embree](https://github.com/NixOS/nixpkgs/blob/6fb0a4dd2a6e10f4b966b6be664348302f578985/pkgs/development/libraries/embree/default.nix) is failing on macOS currently. And so building blender on macOS also fails on the version prior to this commit.

I've created an issue for the embree problems here: https://github.com/NixOS/nixpkgs/issues/99049

Hoping we can continue with this PR for now and deal with the embree error separately.
