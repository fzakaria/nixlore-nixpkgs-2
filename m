From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 1.1.0 -> 1.1.0
Date: Wed, 18 May 2022 01:07:16 +0000
Message-ID: <172290.c1129463617@nixpkgs.nixlore.dev>
In-Reply-To: <172290@nixpkgs.nixlore.dev>
References: <172290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172290#issuecomment-1129463617
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-172290]$ ./results/meshcentral/bin/meshcentral
ERR: /nix/store/g5k5spcmf1lsx574n4dk9h2z489gwind-meshcentral-1.0.19/libexec/meshcentral/node_modules/@yetzt/nedb/lib/datastore.js:77
    if (err) { throw err; }
               ^

[Error: ENOENT: no such file or directory, open '/nix/store/g5k5spcmf1lsx574n4dk9h2z489gwind-meshcentral-1.0.19/libexec/meshcentral/deps/meshcentral-data/meshcentral-power.db'] {
  errno: -2,
  code: 'ENOENT',
  syscall: 'open',
  path: '/nix/store/g5k5spcmf1lsx574n4dk9h2z489gwind-meshcentral-1.0.19/libexec/meshcentral/deps/meshcentral-data/meshcentral-power.db'
}
ERROR: Unable to write to mesherrors.txt.
Error: Command failed: /nix/store/i9x1ajwr756r2z9jnb2nhip50a3xms51-nodejs-16.15.0/bin/node /home/artturin/.cache/nixpkgs-review/pr-172290/results/meshcentral/bin/meshcentral --launch 1290651
/nix/store/g5k5spcmf1lsx574n4dk9h2z489gwind-meshcentral-1.0.19/libexec/meshcentral/node_modules/@yetzt/nedb/lib/datastore.js:77
    if (err) { throw err; }
               ^

[Error: ENOENT: no such file or directory, open '/nix/store/g5k5spcmf1lsx574n4dk9h2z489gwind-meshcentral-1.0.19/libexec/meshcentral/deps/meshcentral-data/meshcentral-power.db'] {
  errno: -2,
  code: 'ENOENT',
  syscall: 'open',
  path: '/nix/store/g5k5spcmf1lsx574n4dk9h2z489gwind-meshcentral-1.0.19/libexec/meshcentral/deps/meshcentral-data/meshcentral-power.db'
}
```
