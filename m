From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-bin: 7.2.0 -> 7.4.1
Date: Fri, 08 Sep 2023 20:41:44 +0000
Message-ID: <246661.c1712200135@nixpkgs.nixlore.dev>
In-Reply-To: <246661@nixpkgs.nixlore.dev>
References: <246661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246661#issuecomment-1712200135
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fin444 @GTrunSec Looks good overall and both work in X11 (I didn't test wayland), but a request:

* The explanatory contents of the commit message of the previous commit in this PR (https://github.com/NixOS/nixpkgs/commit/0d5de6501c043803ce7736f3a7af3ba2eff7d832) should be retained in comments. There should never be non-obvious code that's "just there" without explanation.

And a question:

* It seems a bit weird to add another package into `passthru.latest` (though I couldn't find anything technically wrong with it). Most packages in `pkgs/top-level/all-packages.nix` add an independent package with `_latest` suffix. Maybe this package should do it as well?
