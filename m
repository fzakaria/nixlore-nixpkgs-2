From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Wed, 14 Dec 2022 17:38:54 +0000
Message-ID: <205190.c1351834131@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1351834131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Did something like that. Notably also all path tests (property and unit tests) can now be ran with a single `nix-build lib/path/tests`. That `default.nix` file can also be used for a `nix-shell` to run `lib/path/tests/prop.sh` directly.
