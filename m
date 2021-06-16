From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix: wrap with runtime dependencies
Date: Wed, 16 Jun 2021 17:29:51 +0000
Message-ID: <127107.c862571446@nixpkgs.nixlore.dev>
In-Reply-To: <127107@nixpkgs.nixlore.dev>
References: <127107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127107#issuecomment-862571446
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://github.com/NixOS/cabal2nix/pull/489> improves the error message significantly, without fetchers present:
```
builder for '/nix/store/l01kvyjrylzcfyv1aj8nblplqddasxjh-cabal2nix-f.drv' failed with exit code 1; last 2 log lines:
  installing
  cabal2nix: user error (*** Found neither a .cabal file nor package.yaml. Exiting.)
error: build of '/nix/store/l01kvyjrylzcfyv1aj8nblplqddasxjh-cabal2nix-f.drv' failed
```
Thus I think we'll just have to cut a release with that PR to resolve the issue.
