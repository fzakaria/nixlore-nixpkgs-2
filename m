From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network_cmds fails to build on unstable and master
Date: Sat, 16 Apr 2022 21:53:58 +0000
Message-ID: <168977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168977
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is very recent, within the last day or two, but affects both unstable and master. Whan I attempt to build `pkgs.darwin.network_cmds`, it first fails with this compilation error:
```
/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/validator/val_secalgo.c:228:8: error: incomplete definition of type 'struct DSA_SIG_st'
        dsasig->r = R;
        ~~~~~~^
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168977
