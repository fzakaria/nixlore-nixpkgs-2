From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Sun, 31 Mar 2024 01:52:13 +0000
Message-ID: <257730.c2028526152@nixpkgs.nixlore.dev>
In-Reply-To: <257730@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#issuecomment-2028526152
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eldritch-cookie I'm cool handing this off to you!

@maralorn eh I think nixpkgs is somewhat stuck supporting `hpack`. Too many libraries and projects use it. I guess an alternative would be a separate intermediate source-to-source derivation that just runs `hpack` and then people could hand that munged source to `callCabal2nix`

Regardless, the fact that the `hpack` support can't handle basic monorepo features is definitely worth fixing! Multi-package, monorepo is a very common Haskell code architecture in the wild after all :)
