From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 02:01:14 +0000
Message-ID: <127790.c919637160@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-919637160
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm excited to see an automated package update for R! How often will in land in nixpkgs? If it won't happen often, I'll probably just point my development environment at your repo.

It's still early days, I have some issues to sort out (CRAN deletes packages and this causes problems) and before any automated PRs happen will need to sort out hydra so all the packages are built. I personally would want at least monthly updates since CRAN moves pretty quickly. If we select some "core packages" then we could generate a PR whenever they change (and successfully build).

Feel free to use my branch, I intend to keep it updating daily.
