From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Mon, 11 Oct 2021 23:41:44 +0000
Message-ID: <141229.c940520667@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-940520667
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's good to document, but we need some policy of how to handle bumps in terms of failing builds and when we merge r-updates back into master. We will not be able to keep failing builds at zero, which is what the wording currently implies. HaskellPackages has a defined set of "core" packages that must build and we could consider doing something similar. Certainly, the packages used iby `generate-r-packages.R` absolutely must not be broken at a bare minimum.
