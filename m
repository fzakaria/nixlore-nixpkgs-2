From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump R packages
Date: Fri, 07 May 2021 03:23:27 +0000
Message-ID: <121819.c834034660@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819#issuecomment-834034660
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `--dry-run` is working now. Thanks for the pointer! I confirmed that all of the lines I deleted in `default.nix` were references to packages that were removed from the CRAN repository. (https://cran.microsoft.com/web/packages/rpg/index.html, etc.)

Should be good to merge if the standard isn't to build all of these packages?

Also, as for the hydra process, I opened a post on discourse that you might want to chime in on: https://discourse.nixos.org/t/automated-package-updates/12908 . I'm a bit new around here, so I didn't quite understand @jonringer's response fully. Have been meaning to dive in and try to understand it to the point of asking more meaningful questions :)
