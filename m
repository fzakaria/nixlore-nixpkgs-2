From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r-modules/generic-builder.nix does not run tests, contrary to code comment
Date: Tue, 30 Aug 2022 20:31:14 +0000
Message-ID: <98575.c1232135889@nixpkgs.nixlore.dev>
In-Reply-To: <98575@nixpkgs.nixlore.dev>
References: <98575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98575#issuecomment-1232135889
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`R CMD check` also tests the packages, unlike `R CMD INSTALL`.  We can of course disable extraneous or CRAN-specific checks (e.g. `--no-manual`, etc.).
