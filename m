From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Sun, 04 Sep 2022 19:33:53 +0000
Message-ID: <189344.c1236401798@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#issuecomment-1236401798
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess .orig file should not be installed:
> 
> ```
> $ ls results/mepo/bin/*.orig
> results/mepo/bin/mepo_ui_menu_user_pin_updater.sh.orig
> ```

I'm trying to reproduce this.

We might need `--no-backup-if-mismatch` in `patchFlags`.  I'm surprised that isn't the default.
