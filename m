From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackagesExtensions: override all Python package sets at once
Date: Sat, 21 Aug 2021 16:14:24 +0000
Message-ID: <91850.c903139259@nixpkgs.nixlore.dev>
In-Reply-To: <91850@nixpkgs.nixlore.dev>
References: <91850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91850#issuecomment-903139259
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to this, because I kind of need something like this at the moment! Because currently even if you try to overlay all packages via `python39Packages = python39Packages.override { overrides = ... }`, you'll still miss `python39.pkgs` and others. So something like this really feels necessary.

Seems like many other people agree too, I'm willing to merge if conflicts are fixed :)
