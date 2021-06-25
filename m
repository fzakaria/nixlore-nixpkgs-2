From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Fri, 25 Jun 2021 15:00:33 +0000
Message-ID: <123401.c868561814@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-868561814
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of `latestPackageWithModules`. Nix has never tried to automatically find a configuration that satisfies some constraints for the user; instead the user has to specify the desired configuration. Finding a feasible configuration is inherently slow (and I dread the logical end status - somebody writing a SAT solver in Nixpkgs...).
