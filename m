From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 8.32 -> 9.0
Date: Mon, 27 Sep 2021 03:00:36 +0000
Message-ID: <139541.r763799761@nixpkgs.nixlore.dev>
In-Reply-To: <139541@nixpkgs.nixlore.dev>
References: <139541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139541#pullrequestreview-763799761
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, one very long rebuild later, darwin stdenv is building.

Also tested on x86_64-linux: stdenv, pkgsMusl.coreutils, pkgsStatic.coreutils, pkgsCross.aarch64-multiplatform.coreutils. Problematic leaf packages will probably need to be addressed individually in staging-next.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
