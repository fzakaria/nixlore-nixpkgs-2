From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-haskell: Unbreak / update to Tensorflow 2.4
Date: Wed, 14 Apr 2021 14:22:02 +0000
Message-ID: <119411.r635681798@nixpkgs.nixlore.dev>
In-Reply-To: <119411@nixpkgs.nixlore.dev>
References: <119411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119411#pullrequestreview-635681798
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like `tensorflow-core-ops`, `tensorflow-logging`, `tensorflow`, `tensorflow-opgen`, and `tensorflow-ops` are all marked as broken in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.

Could you remove them from the broken packages list (assuming that they all compile)?
