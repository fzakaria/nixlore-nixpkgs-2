From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCargoPackage fails when a dependency uses `[workspace.dependencies]`
Date: Sat, 23 Dec 2023 04:50:28 +0000
Message-ID: <202762.c1868205345@nixpkgs.nixlore.dev>
In-Reply-To: <202762@nixpkgs.nixlore.dev>
References: <202762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202762#issuecomment-1868205345
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actually even have [tests for this in tree](https://github.com/NixOS/nixpkgs/tree/f1536eedd821aa210df5577eda124603cc87c5b0/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance) now, so this can be closed.
