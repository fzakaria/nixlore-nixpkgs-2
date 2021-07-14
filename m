From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: 1.3.3 -> 2.0.5
Date: Wed, 14 Jul 2021 01:55:17 +0000
Message-ID: <129992.c879524319@nixpkgs.nixlore.dev>
In-Reply-To: <129992@nixpkgs.nixlore.dev>
References: <129992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129992#issuecomment-879524319
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Do you know if the license is gpl2Only or gpl2Plus?

Fixed, thanks.

> deprecated alias

Fixed, thanks.

> If you add with python3.pkgs; to the callPackages function in all-packages.nix we can just use buildPythonApplication, fetchPypi, etc. as inputs.

Pulling all of python3.pkgs into scope is an anti-pattern in my opinion (just like pulling in all of lib is). At the cost of having to be a bit more specific, it becomes clear where things are coming from.
