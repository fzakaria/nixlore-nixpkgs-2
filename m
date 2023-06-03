From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Sat, 03 Jun 2023 18:52:51 +0000
Message-ID: <192667.c1575127384@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1575127384
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

direnv/direnv#990 is still open. I still haven't signed off on it. This PR would still artificially limit the ability of users to override direnv stdenv functions when using this installation mechanism.

that is to say: no - there's no change, as the referenced PR is stagnate right now too. If we can get that merged, I'm happy to assign here once the appropriate changes are made to allow `extraConfig` or such to propagate into the nix installed direnv / nix-direnv environments.
