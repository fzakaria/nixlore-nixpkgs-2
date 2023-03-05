From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 19.0.1 -> 20.0.0
Date: Sun, 05 Mar 2023 16:10:27 +0000
Message-ID: <219584.r1325241857@nixpkgs.nixlore.dev>
In-Reply-To: <219584@nixpkgs.nixlore.dev>
References: <219584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219584#pullrequestreview-1325241857
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds for me

```sh-session
$ nixpkgs-review pr 219584                                                      
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/219584/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1490, done.
remote: Counting objects: 100% (700/700), done.
remote: Compressing objects: 100% (14/14), done.
remote: Total 1490 (delta 692), reused 687 (delta 686), pack-reused 790
Receiving objects: 100% (1490/1490), 1.12 MiB | 3.54 MiB/s, done.
Resolving deltas: 100% (1023/1023), completed with 228 local objects.
From https://github.com/NixOS/nixpkgs
   03057aa1fd4..794f34657e0  master                -> refs/nixpkgs-review/0
 + 024c0dc1e44...4653526efb7 refs/pull/219584/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/toastal/.cache/nixpkgs-review/pr-219584/nixpkgs 794f34657e066a5e8cc4bb34491fee02240c6ac4
Preparing worktree (detached HEAD 794f34657e0)
Updating files: 100% (33809/33809), done.
HEAD is now at 794f34657e0 Merge pull request #219625 from NickCao/eigenmath
$ git merge --no-commit --no-ff 4653526efb760b7c889df4b7e1ea90e1b305a5c0
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/toastal/.cache/nixpkgs-review/pr-219584/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/219584

1 package built:
iosevka
```

Reviewed-by: toastal <toastal@users.noreply.github.com>
