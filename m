From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 16:35:46 +0000
Message-ID: <95226.c738883104@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738883104
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The assets are indeed not where they should be.
> 
> Also, the error from my `nixos-rebuild build` was a fluke. At least after building it once with `nix-build`.

Hmm, then that means the git-lfs commands don't do anything? I'm quite confused here. Perhaps check if there are anything under the `assets` directory before running each `git` command in `postFetch` hook? Also what happens if you make `deepClone` `true`?
