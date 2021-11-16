From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.databricks-connect. Split into major versions
Date: Tue, 16 Nov 2021 15:43:05 +0000
Message-ID: <146250.c970400492@nixpkgs.nixlore.dev>
In-Reply-To: <146250@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250#issuecomment-970400492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't allow multiple versions in `python-packages.nix`. Anyway, you should use `packageOverrides` if you want to override a Python package because its reverse dependencies have to use the same version.
