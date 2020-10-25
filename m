From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.trifecta: dontCheck on darwin
Date: Sun, 25 Oct 2020 02:08:55 +0000
Message-ID: <101602.r516319167@nixpkgs.nixlore.dev>
In-Reply-To: <101602@nixpkgs.nixlore.dev>
References: <101602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101602#pullrequestreview-516319167
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Normally we like to send PRs touching `pkgs/development/haskell-modules/configuration-common.nix` to the `haskell-updates` branch, but since you need this to unbreak `master`, let's just merge it in to `master`.

Feel free to merge after ofborg finishes (or before if you've tested it locally and know it should be working).

cc @peti

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
