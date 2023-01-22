From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_16: 0.16.0 -> 0.16.1
Date: Sun, 22 Jan 2023 14:08:37 +0000
Message-ID: <212110.r1264777393@nixpkgs.nixlore.dev>
In-Reply-To: <212110@nixpkgs.nixlore.dev>
References: <212110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212110#pullrequestreview-1264777393
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yes, [Merge branch 'NixOS:master' into patch-1](https://github.com/NixOS/nixpkgs/pull/212110/commits/ddc3d0c6455093ff56f62b743e90bc6cb901c362) shouldn't be there (from the GitHub UI it seems like a normal but empty commit). https://git-rebase.io/ might help ;)

And please also do check `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` (definitely required here - would be nice if you could also post the result / final output) and test Sway for such changes (updating libraries is a bit more difficult to start with than updating unmaintained packages but the checklist and https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md should help). Thanks!

And welcome to Nixpkgs :)
