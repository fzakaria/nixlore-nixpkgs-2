From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget2: 1.99.2 -> 2.0.0
Date: Thu, 30 Sep 2021 23:34:27 +0000
Message-ID: <140090.c931779092@nixpkgs.nixlore.dev>
In-Reply-To: <140090@nixpkgs.nixlore.dev>
References: <140090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140090#issuecomment-931779092
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot use `nixpkgs-review` to build this, it says "Nothing to be built" (same with the other PR):

```
 nixpkgs-review pr 140090
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/140090/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 7 (delta 0), reused 3 (delta 0), pack-reused 0
Unpacking objects: 100% (7/7), 16.01 KiB | 298.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 7e4da1d1940...6ff40871c0a refs/pull/140090/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-140090/nixpkgs 9a23237031b385945132c8dac7d7ad97ece67408
Preparing worktree (detached HEAD 9a23237031b)
Updating files: 100% (28128/28128), done.
HEAD is now at 9a23237031b Merge pull request #139989 from zhaofengli/bochs-nogui
$ git merge --no-commit --no-ff 6ff40871c0a5873ef510ff10a1edbef327bc6ae6
Automatic merge went well; stopped before committing as requested
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/140090
```
