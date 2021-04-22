From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Thu, 22 Apr 2021 00:04:12 +0000
Message-ID: <120113.c824441775@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-824441775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is allowed for pythonPackages, done at multiple other places (https://search.nix.gsc.io/?q=overridePythonAttrs&i=nope&files=pkgs%2Fdevelopment%2Fpython-modules&repos=) and necessary for bigger ones like home-assistant. If a package version is required for multiple other packages it should be moved to the top level python file instead of being overwritten multiple times.
