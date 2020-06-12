From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.12 -> 1.16
Date: Fri, 12 Jun 2020 16:54:35 +0000
Message-ID: <90098.c643381954@nixpkgs.nixlore.dev>
In-Reply-To: <90098@nixpkgs.nixlore.dev>
References: <90098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90098#issuecomment-643381954
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.

This can be done with:
```
git reset HEAD~1
git add -- pkgs/
git commit --amend --no-edit
git push ... ... --force
```
