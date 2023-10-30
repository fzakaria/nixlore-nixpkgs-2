From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Calckey
Date: Mon, 30 Oct 2023 04:46:09 +0000
Message-ID: <217248.c1784473238@nixpkgs.nixlore.dev>
In-Reply-To: <217248@nixpkgs.nixlore.dev>
References: <217248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217248#issuecomment-1784473238
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I've discovered a working version of [pnpm2nix](https://github.com/nzbr/pnpm2nix-nzbr), and it works really well: Usage example: https://github.com/tlm-solutions/kindergarten/blob/c24b8b3700658dd56ec163941a7e604eae0575c9/derivation.nix Maybe this would help, but I don't know, how it is about using external tooling in nixpkgs? Maybe this version of pnpm2nix would have to be merged into nixpkgs?

awesome! Imma integrate this in #259829 if possible! but we generally sadly don't use external tools in nixpkgs. means we would first need to merge it? will see. this seems a little wonky but should work generally.

### How to proceed with this issue.
As far as I've heard, firefish seems to be kinda stopping development? Probably focusing on forks like Sharkey and Iceshrimp first makes sense. If we get to package them we should also be able to package Firefish! :)
