From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Tue, 17 Oct 2023 14:56:48 +0000
Message-ID: <259855.c1766592653@nixpkgs.nixlore.dev>
In-Reply-To: <259855@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#issuecomment-1766592653
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-259855-1/results/xpipe]$ strace opt/xpipe/app/bin/xpiped
execve("opt/xpipe/app/bin/xpiped", ["opt/xpipe/app/bin/xpiped"], 0x7ffcb6721560 /* 155 vars */) = -1 ENOENT (No such file or directory)
strace: exec: No such file or directory
+++ exited with 1 +++
```

Would you mind creating a room on matrix, so we could figure this out without going back and forth over github?
