From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: Fix cargoSha256
Date: Mon, 17 May 2021 11:53:42 +0000
Message-ID: <123348.r660876068@nixpkgs.nixlore.dev>
In-Reply-To: <123348@nixpkgs.nixlore.dev>
References: <123348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123348#pullrequestreview-660876068
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I can confirm the new hash.
I guess this was either missed by #122016 or is caused by something else related to #121259 (I didn't take a closer look at what caused it in this case). Unfortunately those hashes aren't that stable but that should hopefully improve over time.

**Edit:** Need to temporarily convert this to a draft. I thought only `rav1e` was using `cargo-c` but it seems like that has changed (should still be only `rav1e` and `libheif` (which also causes much fewer rebuilds: #121886) ~~maybe CI also counts packages that haven't been build on `nixos-unstable` yet - which could be still high due to the recent `staging-next` merge~~; not sure why but this seems like some sort of CI "malfunction" (https://gist.github.com/GrahamcOfBorg/1e514ecff635ed44b6297281ca3d1e35 lots of Haskell rebuilds, etc.)).

Reviewed-by: primeos <primeos@users.noreply.github.com>
