From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: allow disabling web support; disable on aarch64-darwin due to #172397
Date: Mon, 04 Jul 2022 14:53:28 +0000
Message-ID: <179924.c1173908670@nixpkgs.nixlore.dev>
In-Reply-To: <179924@nixpkgs.nixlore.dev>
References: <179924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179924#issuecomment-1173908670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

twisted only optionally depends on pyopenssl https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/development/python-modules/twisted/default.nix#L138

If this is fixed with #179844, then we don't need to do anything here. Can you check that?

---

Edit: I just checked this against staging-next and on linux there is no longer a pyopenssl dependency. So it is very likely that this is the same case on darwin and we don't need this PR at all.
