From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 13:01:36 +0000
Message-ID: <110584.c765997263@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-765997263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is used in maintainers/scripts/check-maintainer-github-handles.sh and maintainers/scripts/update-luarocks-packages. If it should be removed we would need to find alternatives.

I would suggest you take this upstream instead of moving the discussion to downstream packaging. Debian also ships this package in main like many other distros https://repology.org/project/parallel/information.

> In addition, there's a simpler, less buggy alternative "parallel" program in moreutils.

According to IRC this is not a drop in replacement.
