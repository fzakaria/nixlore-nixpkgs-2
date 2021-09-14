From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Tue, 14 Sep 2021 19:05:53 +0000
Message-ID: <137877.c919436366@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-919436366
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: after doing just a touch of digging in https://github.com/iains/gcc-darwin-arm64, it looks like this may plausibly already be fixed "upstream", perhaps in https://github.com/iains/gcc-darwin-arm64/pull/46 or https://github.com/iains/gcc-darwin-arm64/commit/7bdd75771b961368d28d64b2a0c5b216ae1a3856 so as a result I think a good next step is indeed to try regenerating the patch that @bobrik's `nixpkgs` change is applying to `gcc11` to add the `aarch64-darwin` port to see if that enables us to get any further...
