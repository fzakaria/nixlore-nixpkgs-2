From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=98r-SASxport-1.7.0=E2=80=99_marked_as_broken?=
Date: Wed, 28 Sep 2022 21:38:05 +0000
Message-ID: <193198.c1261491728@nixpkgs.nixlore.dev>
In-Reply-To: <193198@nixpkgs.nixlore.dev>
References: <193198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193198#issuecomment-1261491728
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the details, I've checked out the CRAN website and understand what you mean (I could find SASxport in the archives folder).

> The CRAN and BioC repositories are curated in the sense that packages failing their internal checks are removed

I dont really use R, just help some colleagues getting R packages via nix. Is there a way to run these internal checks in nixpkgs ? 
Does CRAN keep logs about why the package got removed ? 
If I remove the `broken = true` from rPackages.SASxport and it builds fine so I wonder if I could run these checks myself to see if it's fine or how I can help.
