From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r-modules/generic-builder.nix does not run tests, contrary to code comment
Date: Tue, 30 Aug 2022 20:26:45 +0000
Message-ID: <98575.c1232131642@nixpkgs.nixlore.dev>
In-Reply-To: <98575@nixpkgs.nixlore.dev>
References: <98575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98575#issuecomment-1232131642
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that R CMD CHECK Is needed for package development to ensure that the package complies with R package requirements. R CMD INSTALL may be sufficient here, as our goal is to install packages, not to submit them to CRAN. In other words, a package that fails R CMD CHECK may still be perfectly usable.
