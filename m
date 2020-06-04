From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.shellingham: 1.3.1 -> 1.3.2"
Date: Thu, 04 Jun 2020 11:37:27 +0000
Message-ID: <89475.c638794096@nixpkgs.nixlore.dev>
In-Reply-To: <89475@nixpkgs.nixlore.dev>
References: <89475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89475#issuecomment-638794096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would much more prefer an actual fix for 1.3.2 than taking the easy way out and revert.

A quick look at the contents of the tarball shows this package is PEP 517 compatible, so passing `format = "pyproject";` should fix the issue.

Note this is the new standard in Python packaging and that in the future it will also be the new default in `buildPython*`.
