From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Sat, 25 Dec 2021 13:25:17 +0000
Message-ID: <151909.c1001017743@nixpkgs.nixlore.dev>
In-Reply-To: <151909@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#issuecomment-1001017743
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this PR might make it easier to add support for aarch64-darwin, so I poked around a little for fun. Ran into an error however

I don't have any device with `aarch64-darwin` platform so cannot help with this, but note that even for `x86_64-darwin` you might need some extra patches - see the relevant pieces of `tensorflow` build, e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tensorflow/default.nix#L105 Not sure if the subset of TF targets required by `jaxlib` will also require these patches, but JFYI.
