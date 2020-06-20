From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: improve cross-compilation of extension modules, fixes #91171
Date: Sat, 20 Jun 2020 15:44:25 +0000
Message-ID: <91178.c647011627@nixpkgs.nixlore.dev>
In-Reply-To: <91178@nixpkgs.nixlore.dev>
References: <91178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91178#issuecomment-647011627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not do this for Darwin because I am pretty sure it will break then given the `python-3.x-distutils-C++.patch` and `pkgs/development/python-modules/pysqlite/default.nix`.
