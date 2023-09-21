From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 1.23.0 -> 1.23.2
Date: Thu, 21 Sep 2023 05:53:58 +0000
Message-ID: <256100.r1636957851@nixpkgs.nixlore.dev>
In-Reply-To: <256100@nixpkgs.nixlore.dev>
References: <256100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256100#pullrequestreview-1636957851
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Includes https://github.com/louislam/uptime-kuma/releases/tag/1.23.1 and https://github.com/louislam/uptime-kuma/releases/tag/1.23.2

```
$ nixpkgs-review pr 256100
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/256100/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 7 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (7/7), 4.68 KiB | 154.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 16595930def3...1301f8252526 refs/pull/256100/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/tom/.cache/nixpkgs-review/pr-256100/nixpkgs 79c4cde07b16c5cd33bf5d00d7938a1c9ad8eb7a
Preparing worktree (detached HEAD 79c4cde07b16)
Updating files: 100% (37233/37233), done.
HEAD is now at 79c4cde07b16 Merge #256396: bind: 9.18.18 -> 9.18.19
$ git merge --no-commit --no-ff 1301f825252670158c8a80885f3c540ef053af06
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/pr-256100/nixpkgs nixpkgs-overlays=/tmp/tmpa5yonl12 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/tom/.cache/nixpkgs-review/pr-256100/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/256100

1 package built:
uptime-kuma

$ /nix/store/ggza64x1frk77rcyzlpc3nwwp5v726vf-nix-2.17.0/bin/nix-shell /home/tom/.cache/nixpkgs-review/pr-256100/shell.nix --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/pr-256100/nixpkgs nixpkgs-overlays=/tmp/tmpa5yonl12
```

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
