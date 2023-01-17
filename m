From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypi: move to top level
Date: Tue, 17 Jan 2023 17:37:46 +0000
Message-ID: <211256.c1385787581@nixpkgs.nixlore.dev>
In-Reply-To: <211256@nixpkgs.nixlore.dev>
References: <211256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211256#issuecomment-1385787581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for consistency, `pkgs/development/interpreters/python/fetchpypi.nix` should be moved to `pkgs/build-support/fetchpypi/default.nix`. `fetchPypi` should exist at the top-level, then be inherited (through callPackages) by `python.pkgs`.
