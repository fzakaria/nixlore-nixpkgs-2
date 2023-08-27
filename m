From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: use ctest and skip failing test on macOS
Date: Sun, 27 Aug 2023 22:02:33 +0000
Message-ID: <251849.c1694772079@nixpkgs.nixlore.dev>
In-Reply-To: <251849@nixpkgs.nixlore.dev>
References: <251849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251849#issuecomment-1694772079
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which macOS versions does Nix usually test with and when do you plan to move on to macOS 14 after its release?

That's a good question, I don't know. I always thought that it was on an old macOS version since the test was passing on Hydra, but it recently started failing (e.g. https://hydra.nixos.org/build/232479806). I'm going to temporarily modify this PR to call `sw_vers` to see what it says, and I'll also ask on Matrix.
