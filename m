From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages: revert removal of `scandir` and `typing`
Date: Tue, 13 Dec 2022 00:56:14 +0000
Message-ID: <205808.c1347592123@nixpkgs.nixlore.dev>
In-Reply-To: <205808@nixpkgs.nixlore.dev>
References: <205808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205808#issuecomment-1347592123
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Purely from the POV of #205742, `python2Packages.pathlib2` still does not build due to the removal of `python2Packages.typing`.  Additionally reverting ff692673773f18ca8940486f3a020212df2b7e76 to reinstate `python2Packages.typing` allows both `python2Packages.pathlib2` and `gimp.override { withPython = true; }` to build correctly.
