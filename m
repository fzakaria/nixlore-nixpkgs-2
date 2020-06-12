From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 13:09:36 +0000
Message-ID: <90143.c643261884@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643261884
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I'm being clear:
- `Agda-2.6.1` has `hydraPlatforms = []`
- `Agda` (as currently in nixpkgs) also has `hydraPlatforms = []` set by `cabal2nix`
- `Agda` is build by hydra
- Why does something special need to be done for `Agda-2.6.1`?
