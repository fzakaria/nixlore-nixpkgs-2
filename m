From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix docs cross compilation (again)
Date: Sat, 17 Apr 2021 13:23:37 +0000
Message-ID: <119705.c821822079@nixpkgs.nixlore.dev>
In-Reply-To: <119705@nixpkgs.nixlore.dev>
References: <119705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119705#issuecomment-821822079
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, have you tried this PR?

```
$ git checkout origin/master
HEAD is now at 7919518f023 Merge pull request #119679 from AndersonTorres/quick-modifications

$ git cherry-pick f89cb8280ca9367e6e26f2cd337aa4c9f05c959c
[detached HEAD f8e7f2b8848] glib: fix docs cross compilation (again)
 Date: Sat Apr 17 14:33:00 2021 +0200
 1 file changed, 12 insertions(+), 2 deletions(-)

$ nix-build . -A pkgsCross.aarch64-multiplatform.glib
/nix/store/5hdfqz6k099cpcqariwkwjk5f4irgviw-glib-2.66.8-aarch64-unknown-linux-gnu-bin
```
