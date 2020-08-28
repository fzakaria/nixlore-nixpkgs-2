From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add update script
Date: Fri, 28 Aug 2020 12:08:38 +0000
Message-ID: <96366.c682489739@nixpkgs.nixlore.dev>
In-Reply-To: <96366@nixpkgs.nixlore.dev>
References: <96366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96366#issuecomment-682489739
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The package name is not necessarily equivalent to the crate name (e.g. `wasm-bindgen` vs `wasm-bindgen-cli`)
> * Several packages need a re-created lockfile first.
> * I don't see how `cargoSha256` gets updated
> 
> If we use an update script like this, we'll probably end up with invalid version updates (e.g. due to r-ryantm's logic that can't catch all cases of rust-related packaging hacks IIRC).

I was considering interactive use by a maintainer, where it can be handy to get a quick overview of derivations that you might need to update. I didn't know/realize that r-ryantm was using the same maintainer scripts. Then this would indeed misfire too often to be useful.

Thanks for the review!
