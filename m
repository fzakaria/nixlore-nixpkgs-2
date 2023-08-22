From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] gitlab-runner: 16.2.1 -> 16.3.0
Date: Tue, 22 Aug 2023 09:12:11 +0000
Message-ID: <250699.r1588931935@nixpkgs.nixlore.dev>
In-Reply-To: <250699@nixpkgs.nixlore.dev>
References: <250699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250699#pullrequestreview-1588931935
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The CI failure should be unrelated, as it is attempting to fetch an unrelated ref

```
Fetching the repository
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --progress --no-recurse-submodules --depth=1 origin +refs/pull/250698/merge:refs/remotes/pull/250698/merge
  Error: fatal: couldn't find remote ref refs/pull/250698/merge
  The process '/usr/bin/git' failed with exit code 128
```

Reviewed-by: yayayayaka <yayayayaka@users.noreply.github.com>
