From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Thu, 03 Aug 2023 02:31:01 +0000
Message-ID: <138321.c1663206431@nixpkgs.nixlore.dev>
In-Reply-To: <138321@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#issuecomment-1663206431
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you should be able to get it to go in `extraRustcOpts` without changing crate2nix, but if that is not the case I would be happy to change `crate2nix` so it is.

I don't think there is a way to add that flag to `extraRustcOpts` and I've been hackily patching the generated `Cargo.nix` this whole time to work around it. If your offer still stands I would appreciate you looking into it.
