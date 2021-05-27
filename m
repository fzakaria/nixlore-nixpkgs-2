From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.19.3 -> 0.19.5
Date: Thu, 27 May 2021 15:01:23 +0000
Message-ID: <123874.c849708370@nixpkgs.nixlore.dev>
In-Reply-To: <123874@nixpkgs.nixlore.dev>
References: <123874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123874#issuecomment-849708370
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Profpatsch carnix / cargo2nix to the rescue? Any preferences or do you have something prepared already? EDIT: carnix does not work with tree-sitter's Cargo.lock and seems abandoned (404). I have updated the cargo hash for now. Not sure why I have a different one locally. There's definitely something funny going on.

It might be a problem with the `buildRustCrate` stuff, but not really in this updates scope to figure that out.
