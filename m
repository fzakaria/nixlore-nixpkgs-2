From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Fri, 10 Mar 2023 22:25:43 +0000
Message-ID: <217084.c1464556932@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1464556932
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we merge all lock files into one, like `nodePackages` do currently? It can save many duplicated dependencies, but making it hard to update individual packages (conflicts!).

Merging lock files also enables the possibility to keep only semver incompatible versions of the same package, though it is against the original purpose of the lock file.
