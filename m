From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow not passing a FOD hash
Date: Mon, 12 Sep 2022 12:21:41 +0000
Message-ID: <190925.c1243659573@nixpkgs.nixlore.dev>
In-Reply-To: <190925@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925#issuecomment-1243659573
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Note that this will currently break two packages, which for some reason depend on `cargoDepsCopy` even though its unset later in the hook. The fix is very simple for both of them (`$NIX_BUILD_TOP/$cargoDepsCopy` -> `$cargoDepsCopy`), but im not sure if its preferable to do that in another PR. Figured I'd ask for some feedback.~~


Edit: doesn't apply to this PR anymore.
