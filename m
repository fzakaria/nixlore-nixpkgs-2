From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Tue, 11 Aug 2020 06:43:35 +0000
Message-ID: <89563.c671760715@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-671760715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For semver-compatible versions in transitive dependencies, Cargo will use the same version for all transitive dependencies (typically the latest version permitted by semver, unless dependencies have more specific constraints).

I guess I'm just jaded by the python ecosystem (and even more so by the machine learning ecosystem) which has no set standard and is subject to breakages all the time.
