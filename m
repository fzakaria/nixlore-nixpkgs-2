From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpc: 1.2.1 -> 1.3.1
Date: Sat, 14 Jan 2023 17:08:36 +0000
Message-ID: <209285.c1382859008@nixpkgs.nixlore.dev>
In-Reply-To: <209285@nixpkgs.nixlore.dev>
References: <209285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209285#issuecomment-1382859008
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after changing the hash

```
$ nix log /nix/store/hxdbsilsyad19irzccm17wc95w9c19z3-libmpc-stage3-1.3.1.drv
got build log for '/nix/store/hxdbsilsyad19irzccm17wc95w9c19z3-libmpc-stage3-1.3.1.drv!*' from 'daemon'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/br229vqvzh55lsvpk1qwn5bqqw33s2ny-mpc-1.3.1.tar.gz

gzip: stdin: not in gzip format
tar: Child returned status 1
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/br229vqvzh55lsvpk1qwn5bqqw33s2ny-mpc-1.3.1.tar.gz
```

i checked with file-roller and it contains the correct files

file says tar archive so not compressed?
```
$ file /nix/store/br229vqvzh55lsvpk1qwn5bqqw33s2ny-mpc-1.3.1.tar.gz
/nix/store/br229vqvzh55lsvpk1qwn5bqqw33s2ny-mpc-1.3.1.tar.gz: tar archive
```
