From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: prefix PATH of fuse
Date: Sat, 19 Mar 2022 22:05:44 +0000
Message-ID: <164894.r915038542@nixpkgs.nixlore.dev>
In-Reply-To: <164894@nixpkgs.nixlore.dev>
References: <164894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164894#pullrequestreview-915038542
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Psst. https://github.com/nixos/nixpkgs/blob/1d3edd77efd72a36ce2508d3ba19de3c35452483/pkgs/tools/filesystems/gocryptfs/default.nix#L54-L55
```
[nix-shell:~/.cache/nixpkgs-review/pr-164894]$ RCLONE_CONFIG=/home/ckie/git/nixfiles/secrets/rclone-config rclone mount gdrive:bokkusu-postgres bleh
2022/03/20 00:05:19 mount helper error: fusermount: mount failed: Operation not permitted
2022/03/20 00:05:19 Fatal error: failed to mount FUSE fs: fusermount: exit status 1
```
