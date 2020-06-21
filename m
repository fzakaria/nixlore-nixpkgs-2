From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Sun, 21 Jun 2020 01:17:45 +0000
Message-ID: <89444.c647064784@nixpkgs.nixlore.dev>
In-Reply-To: <89444@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#issuecomment-647064784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, since moving to pyproject format in https://github.com/NixOS/nixpkgs/pull/89444/commits/545ce6ed2d622ffa0e314ff979162e537ec06e76 I've lost `bin/pinnwand` in `$out` :confused: 

Edit: Apparently I lost everything :confused:. The pyproject file is here https://github.com/supakeen/pinnwand/blob/master/pyproject.toml.
```
.
./lib
./lib/python3.8
./lib/python3.8/site-packages
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/METADATA
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/RECORD
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/direct_url.json
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/AUTHORS.rst
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/INSTALLER
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/LICENSE
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/WHEEL
./lib/python3.8/site-packages/UNKNOWN-0.0.0.dist-info/top_level.txt
./nix-support
./nix-support/propagated-build-inputs
```
