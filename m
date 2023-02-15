From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Wed, 15 Feb 2023 15:17:46 +0000
Message-ID: <215330.c1431533476@nixpkgs.nixlore.dev>
In-Reply-To: <215330@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#issuecomment-1431533476
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal I pushed sth, let me know. Basically:

- I updated the `flake.nix` of the himalaya vim plugin to use the himalaya CLI derivation from `develop` and to take its sources from `self` (the local directory). I also apply git flags the same way I do for the CLI, this way each CLI version matches a same vim version.
- I updated `override.nix` to override the himalaya package (take the one from nixpkgs itself instead of `develop`) and to override the sources (taking the archive matching the version of this same himalaya package)

Let me know if it makes sense (or not) to you!
