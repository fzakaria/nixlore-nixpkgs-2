From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: use python3Packages instead of python3.pkgs
Date: Mon, 25 Sep 2023 15:46:43 +0000
Message-ID: <256816.c1734009047@nixpkgs.nixlore.dev>
In-Reply-To: <256816@nixpkgs.nixlore.dev>
References: <256816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256816#issuecomment-1734009047
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~What about downstream (`mkDerivation`) applications that take `python3` as an argument and, possibly, use `python3.withPackages (...)`? Should the documentation also recommend that they consume `python3Packages` and use `python3Packages.python.withPackages`?~~

EDIT: I'm blind, that's exactly what the new docs were suggesting...
