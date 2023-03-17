From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Fri, 17 Mar 2023 19:20:30 +0000
Message-ID: <187919.c1474300659@nixpkgs.nixlore.dev>
In-Reply-To: <187919@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#issuecomment-1474300659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've simply deleted the section which tried to replicate the `crate2nix` documentation.

`crate2nix` exists outside of nixpkgs, so we shouldn't try to replicate its documentation; we should link to it.

`buildRustCrate` *is* part of nixpkgs, so that's what we should document.
