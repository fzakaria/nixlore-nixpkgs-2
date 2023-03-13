From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_darktile_0.0.10_=E2=86=92_0.0.11?=
Date: Mon, 13 Mar 2023 15:40:22 +0000
Message-ID: <220883.c1466388312@nixpkgs.nixlore.dev>
In-Reply-To: <220883@nixpkgs.nixlore.dev>
References: <220883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220883#issuecomment-1466388312
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flexagoon Sure. Here:
```bash
~ nix-shell -p nix-prefetch-git
this path will be fetched (0.01 MiB download, 0.02 MiB unpacked):
  /nix/store/c4djb4fjcbi54ahis6hz8q9v0g0g1la0-nix-prefetch-git
copying path '/nix/store/c4djb4fjcbi54ahis6hz8q9v0g0g1la0-nix-prefetch-git' from 'https://cache.nixos.org'...

~ nix-prefetch-git --rev v0.0.11 https://github.com/liamg/darktile
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-WIf3IsmA/darktile/.git/
remote: Enumerating objects: 1454, done.
remote: Counting objects: 100% (1454/1454), done.
remote: Compressing objects: 100% (1146/1146), done.
remote: Total 1454 (delta 252), reused 1382 (delta 236), pack-reused 0
Receiving objects: 100% (1454/1454), 11.49 MiB | 2.22 MiB/s, done.
Resolving deltas: 100% (252/252), done.
From https://github.com/liamg/darktile
 * tag               v0.0.11    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 93392fc149033cb49dfc39bbba7bc8427799ed6d
path is /nix/store/wdmc7pxznrz8vy0lq3v5sm75v6j4i7zg-darktile
git human-readable version is -- none --
Commit date is 2022-05-10 09:18:01 +0100
hash is 0pr38482an4kkml2lj2xd3z4xnynx5jiix6r8wfaphlq1i4g4yrk
{
  "url": "https://github.com/liamg/darktile",
  "rev": "93392fc149033cb49dfc39bbba7bc8427799ed6d",
  "date": "2022-05-10T09:18:01+01:00",
  "path": "/nix/store/wdmc7pxznrz8vy0lq3v5sm75v6j4i7zg-darktile",
  "sha256": "0pr38482an4kkml2lj2xd3z4xnynx5jiix6r8wfaphlq1i4g4yrk",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```
