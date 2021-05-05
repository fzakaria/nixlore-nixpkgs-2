From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release-haskell.nix: also support aarch64-linux and x86_64-darwin
Date: Wed, 05 May 2021 12:54:32 +0000
Message-ID: <121798.c832663534@nixpkgs.nixlore.dev>
In-Reply-To: <121798@nixpkgs.nixlore.dev>
References: <121798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121798#issuecomment-832663534
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll check if we this is feasible in terms of build resources. Also we'd need to clean up some eval errors by restricting the supported platforms in the configuration for hackage2nix.
