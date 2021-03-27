From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vendir: init at 0.17.0
Date: Sat, 27 Mar 2021 22:03:57 +0000
Message-ID: <117824.c808808829@nixpkgs.nixlore.dev>
In-Reply-To: <117824@nixpkgs.nixlore.dev>
References: <117824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117824#issuecomment-808808829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't manage to test via a sandbox, I built the package, then couldn't figure out how to rebuild it, it would always use the version in the cache.

``nix-build -A vendor --check`` rebuilds it.
