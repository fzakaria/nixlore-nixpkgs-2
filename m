From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Mon, 22 Aug 2022 12:45:46 +0000
Message-ID: <187607.c1222309465@nixpkgs.nixlore.dev>
In-Reply-To: <187607@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#issuecomment-1222309465
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also bumped the rev of the upstream commit, as well as the package version that rev should correspond to.

It also seems like the `checkPhase` can be done against a binary built in release mode, so I deleted the `checkType = "debug"` option, and updated the `postPatch` accordingly.
