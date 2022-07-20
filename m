From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 20 Jul 2022 22:54:18 +0000
Message-ID: <182058.c1190846902@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1190846902
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like plain rename does not work anymore and fails eval. I wonder if [5643714](https://github.com/NixOS/nixpkgs/commit/5643714dea562f0161529ab23058562afeff46d0) somehow relies on new meaning of stdenvBootstrapTools. I don't see how exacly how they are related. Maybe @alyssais knows?

Added a rollback CL to this PR (don't know how to fix it forward). Rollback restores `nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.dist` evaluation for me. WDYT?
