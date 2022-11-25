From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: add to top-level packages
Date: Fri, 25 Nov 2022 16:26:09 +0000
Message-ID: <196646.c1327677182@nixpkgs.nixlore.dev>
In-Reply-To: <196646@nixpkgs.nixlore.dev>
References: <196646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196646#issuecomment-1327677182
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the bad news is that we can't upload `nix-serve-ng` to Hackage, yet, because Darwin builds require Cabal format version 3.6 (for `hsc2hs-options`) and Hackage doesn't accept Cabal format versions newer than 3.0.  So until Hackage supports that you'd have to depend on `nix-serve-ng` from the GitHub repository if you want to support Darwin
