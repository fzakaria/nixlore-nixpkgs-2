From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release.nix: include ocamlPackages in nixpkgs:trunk again
Date: Sun, 26 Sep 2021 23:34:44 +0000
Message-ID: <126934.c927393811@nixpkgs.nixlore.dev>
In-Reply-To: <126934@nixpkgs.nixlore.dev>
References: <126934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126934#issuecomment-927393811
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off topic for this pull request specifically but since rPackages was mentioned, I'd be keen on building rPackages as part of trunk if there's capacity. The rPackages are built by hydra currently as part of the r-updates jobset, but that job is currently pointed at @peti's  r-updates branch. I've requested pointing this at my branch instead (#138210), but if it was part of trunk that'd be significantly better.

Note though that there are currently ~22k R packages.
