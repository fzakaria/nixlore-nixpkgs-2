From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piccata 1.0.1 -> 2.0.0
Date: Fri, 12 Jun 2020 16:56:27 +0000
Message-ID: <90105.c643382826@nixpkgs.nixlore.dev>
In-Reply-To: <90105@nixpkgs.nixlore.dev>
References: <90105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90105#issuecomment-643382826
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.

This can be done with:
```
git reset HEAD~2
git add -- pkgs/
git commit --amend --no-edit
git push ... ... --force
```
