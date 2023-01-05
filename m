From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: init at 1.0.40
Date: Thu, 05 Jan 2023 17:47:37 +0000
Message-ID: <206518.c1372536591@nixpkgs.nixlore.dev>
In-Reply-To: <206518@nixpkgs.nixlore.dev>
References: <206518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206518#issuecomment-1372536591
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that extra empty line breaks the fast-forward:

```
$ git merge --no-commit --no-ff 12b47608a536af24d04e2636334451fc795cca25
Auto-merging maintainers/maintainer-list.nix
Auto-merging pkgs/top-level/all-packages.nix
CONFLICT (content): Merge conflict in pkgs/top-level/all-packages.nix
Automatic merge failed; fix conflicts and then commit the result.
```
