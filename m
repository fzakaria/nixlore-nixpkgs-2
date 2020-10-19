From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: 3.24.21 -> 3.24.23
Date: Mon, 19 Oct 2020 14:20:23 +0000
Message-ID: <100621.c712193245@nixpkgs.nixlore.dev>
In-Reply-To: <100621@nixpkgs.nixlore.dev>
References: <100621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100621#issuecomment-712193245
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Does this miss the hash update? And I guess it is large enough to go to staging?
>
>Hash update? Not sure what do you mean. Maybe large enough?

Nix verifies a secure hash of the source tarball after a download. These hashes are included in the expressions (usually in form `sha256="…";`), and they need to be updated when version is updated. The hash is, for example, printed if you apply `nix-prefetch-url` command-line tool to the URL of the new source tarball. (This will also add the tarball to your Nix store, so it does not need to be re-fetched when you proceed to check the build of the package)
