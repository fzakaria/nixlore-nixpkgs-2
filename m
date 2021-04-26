From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: fix mount.fuse -o setuid=...
Date: Mon, 26 Apr 2021 13:05:10 +0000
Message-ID: <119562.r644646105@nixpkgs.nixlore.dev>
In-Reply-To: <119562@nixpkgs.nixlore.dev>
References: <119562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119562#pullrequestreview-644646105
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you very much for documenting this in the commit message and sorry for the delay. I'm currently low on time and unfortunately won't be able to test this properly but the diff LGTM and the change makes sense to me now (and I realized that the already present `lib/mount_util.c` replacement is for `mount` and `umount`).

Anyway, thanks for this PR and feel free to merge :)

Reviewed-by: primeos <primeos@users.noreply.github.com>
