From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.me-cleaner: move to python-modules
Date: Fri, 17 Sep 2021 20:22:15 +0000
Message-ID: <138176.c922059460@nixpkgs.nixlore.dev>
In-Reply-To: <138176@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176#issuecomment-922059460
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like me_cleaner is in nixpkgs... https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/me_cleaner/default.nix

Oops. Sorry, I totally missed that.

> I'm fine with adding it as a python module, and re-exporting in all-packages as me-cleaner = with python3Packages; toPythonApplication me-cleaner;

If I understand this correclty, this means dropping the old definition from pkgs/tools/misc/me_cleaner/default.nix.

You want `me-cleaner` in all-packages. Currently it is named me_cleaner. I have created an alias for backwards compatibility.
