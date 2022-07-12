From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak postgrest dependencies
Date: Tue, 12 Jul 2022 10:57:23 +0000
Message-ID: <181110.c1181616680@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110#issuecomment-1181616680
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've repurposed this PR for related changes, happy to refile as a new PR if you prefer.

(Besides fixing the postgrest build within nixpkgs, this should also allow postgrest's nix tooling to drop its overrides here: https://github.com/PostgREST/postgrest/blob/main/nix/overlays/haskell-packages.nix, which is why I'd like to fix hspec-wai-json, too.)
