From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haste-client: replace bundlerEnv with cleaner bundlerApp
Date: Wed, 20 Jan 2021 08:38:31 +0000
Message-ID: <110006.r571977885@nixpkgs.nixlore.dev>
In-Reply-To: <110006@nixpkgs.nixlore.dev>
References: <110006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110006#pullrequestreview-571977885
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Ran `nix-build pkgs/top-level/release.nix -A tarball` and `nix shell -f. hydra-unstable -c hydra-eval-jobs -I . pkgs/top-level/release.nix` and everything looked fine.

---

Result of `nixpkgs-review pr 110006` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- haste-client

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
