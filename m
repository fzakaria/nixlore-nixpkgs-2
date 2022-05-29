From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: init at unstable-2022-05-01
Date: Sun, 29 May 2022 17:23:31 +0000
Message-ID: <172970.c1140491288@nixpkgs.nixlore.dev>
In-Reply-To: <172970@nixpkgs.nixlore.dev>
References: <172970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172970#issuecomment-1140491288
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is forked from pass=1.7.4, and unfortunately, it does not have releases on its own.

*UPD*: I stand corrected. It has tag 1.7.4a0 (https://github.com/FiloSottile/passage/releases/tag/1.7.4a0), but it seems to have issues with Makefile, fixed in HEAD:

```
$ git log --oneline 1.7.4a0..HEAD
1262d30 (HEAD -> main, origin/main, origin/HEAD) passage: add fish completion (#14)
a7dd7a9 README: update fzf script (#9)
aa9e158 passage: fix bash completion (#8)
9dae955 passage: remove extraneous endif in Makefile (#12)
cd6cd6c passage: remove fish completions from Makefile (#11)
```
