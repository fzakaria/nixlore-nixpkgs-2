From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources: docs, tests, refactoring
Date: Sat, 25 Dec 2021 14:52:51 +0000
Message-ID: <124875.c1001029580@nixpkgs.nixlore.dev>
In-Reply-To: <124875@nixpkgs.nixlore.dev>
References: <124875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124875#issuecomment-1001029580
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else runs into this: ~you can work around this issue by using `pkgs.emptyDirectory` instead of a nonexistent directory.~ Will update here when I manage to work around the issue.
The next issue is that using `emptyDirectory` isn't allowed because you cannot refer to a nix store path in `builtins.path`..
