From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Mon, 22 Mar 2021 12:36:02 +0000
Message-ID: <117217.c804027604@nixpkgs.nixlore.dev>
In-Reply-To: <117217@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#issuecomment-804027604
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds but errors when run:
```ShellSession
$ ./result/bin/sshfs 
dyld: Library not loaded: /usr/local/lib/libfuse.2.dylib
  Referenced from: /Users/siraben/Git/forks/nixpkgs/./result/bin/sshfs
  Reason: image not found
[1]    92299 abort      ./result/bin/sshfs
```
