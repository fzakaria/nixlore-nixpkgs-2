From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pipx: 1.0.0 -> 1.1.0
Date: Sun, 07 Aug 2022 00:01:57 +0000
Message-ID: <182688.c1207300567@nixpkgs.nixlore.dev>
In-Reply-To: <182688@nixpkgs.nixlore.dev>
References: <182688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182688#issuecomment-1207300567
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to conflict with master, consider rebasing it:

```shell
$ git merge --no-commit --no-ff 3935bbd1fc37894c6743598efada98417f818e19
Auto-merging pkgs/development/python-modules/pipx/default.nix
CONFLICT (content): Merge conflict in pkgs/development/python-modules/pipx/default.nix
Automatic merge failed; fix conflicts and then commit the result.
```
