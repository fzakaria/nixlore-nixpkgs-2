From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cozy: remove
Date: Thu, 13 Jan 2022 20:36:02 +0000
Message-ID: <154903.c1012496040@nixpkgs.nixlore.dev>
In-Reply-To: <154903@nixpkgs.nixlore.dev>
References: <154903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154903#issuecomment-1012496040
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal is ok, but should we have an alias that tells the user why the package is gone?
Something like:
`cozy = throw "cozy was removed because ...";`
could go in `pkgs/top-level/python-aliases.nix`
