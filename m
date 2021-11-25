From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Thu, 25 Nov 2021 18:26:36 +0000
Message-ID: <139621.c979414002@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-979414002
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure, just run `pkgs/development/misc/haskell/hasura/update.sh` from the top-level in nixpkgs. that should hopefully take care of that. just try to build it, if it fails with some reason. maybe some new dependencies need to be vendored, or some vendored need to be removed, that step is sadly trial and error, if it actually comes up.
