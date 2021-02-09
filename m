From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Tue, 09 Feb 2021 19:05:38 +0000
Message-ID: <111802.r586898850@nixpkgs.nixlore.dev>
In-Reply-To: <111802@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#pullrequestreview-586898850
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

installer.simple test fails with
```
chroot: can't execute '[': No such fi[le  o r  di re1c.826543] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
```

looks like `[` is not in path in the chroot.
