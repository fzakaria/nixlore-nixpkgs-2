From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for static builds
Date: Tue, 02 Nov 2021 14:04:18 +0000
Message-ID: <144207.c957647059@nixpkgs.nixlore.dev>
In-Reply-To: <144207@nixpkgs.nixlore.dev>
References: <144207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144207#issuecomment-957647059
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like for the top-level fixpoint (aka `pkgs`) to remain conceptually simple and relying on non-strictness to work, without prescribing what can _not_ be done, even if that's implicit.
Instead we can add to `pkgs/top-level/release.nix` to describe what _is_ known to work and therefore should keep working.
This is to the degree that the community can realistically support this of course. Perhaps that expression could alter the `meta` to set or add specific maintainers to individual packages.
Currently only `stdenv` is listed.
