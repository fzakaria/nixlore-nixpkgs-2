From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.me-cleaner: move to python-modules
Date: Fri, 17 Sep 2021 18:00:06 +0000
Message-ID: <138176.c921980710@nixpkgs.nixlore.dev>
In-Reply-To: <138176@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176#issuecomment-921980710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like me_cleaner is in nixpkgs... https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/me_cleaner/default.nix

I'm fine with adding it as a python module, and re-exporting in all-packages as `me-cleaner = with python3Packages; toPythonApplication me-cleaner;`
