From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Thu, 16 Sep 2021 21:31:03 +0000
Message-ID: <132633.c921268253@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-921268253
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sephii This error seems to be raised [here](https://github.com/matrix-org/seshat/blob/7930413986f15225dc7d27848e8b60fea94bb226/src/database/mod.rs#L207-L214) when seshat checks for supported cyphers. Could you run elements with a temporary home (e.g. `HOME=$(mktemp -d) element-desktop`) to see if that issue continues to exist? Might just miss a migration.
