From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nixpkgsUpdater, new helper for nixpkgs maintainers
Date: Mon, 06 Mar 2023 12:46:10 +0000
Message-ID: <218834.c1456068828@nixpkgs.nixlore.dev>
In-Reply-To: <218834@nixpkgs.nixlore.dev>
References: <218834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218834#issuecomment-1456068828
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais While to some degree this problem already exists in Nixpkgs (there's lots of generated files), this currently mostly only happens with large auto-generated package sets like node2nix, Haskell, etc. which imo should be generated as JSON instead anyways. Considering that, I agree that this PR here is different and potentially problematic for tree-wide updates as you describe. 

I also like your suggestion for upstream to reuse the Nixpkgs expressions as much as possible. We could maybe add a documentation section and some associated tooling for automation for that.
