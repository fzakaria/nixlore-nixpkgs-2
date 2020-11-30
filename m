From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.buildRustCrate: Fix after hashing method change
Date: Mon, 30 Nov 2020 12:52:52 +0000
Message-ID: <105379.r540879148@nixpkgs.nixlore.dev>
In-Reply-To: <105379@nixpkgs.nixlore.dev>
References: <105379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105379#pullrequestreview-540879148
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/NixOS/nixpkgs/blob/8275fc2bde931a240cb8af1ad4f12859f7e6d9bf/pkgs/build-support/rust/build-rust-crate/test/default.nix#L161-L164

We can probably just exchange this for a loop in which we run state against the given expected file name (which can contain wildcards)?
