From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: init at 2.4.4
Date: Fri, 22 Apr 2022 12:46:44 +0000
Message-ID: <169663.c1106479491@nixpkgs.nixlore.dev>
In-Reply-To: <169663@nixpkgs.nixlore.dev>
References: <169663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169663#issuecomment-1106479491
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me for ruby-2.4.4

Log:
```
nix log /nix/store/9m4qr72m3f6wxgks7ysch01af0ad4blh-ruby-2.4.4.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/sy6dr7xxmfrss0l4ylz1xf9wpscrafk0-ruby-2.4.4.tar.gz
source root is ruby-2.4.4
setting SOURCE_DATE_EPOCH to timestamp 1522246441 of file ruby-2.4.4/gems/xmlrpc-0.2.1/xmlrpc.gemspec
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/w7yayg65p8vvi97a2952bpvq7rfwnszp-do-not-regenerate-revision.h.patch
patching file defs/gmake.mk
Hunk #1 FAILED at 325.
1 out of 1 hunk FAILED -- saving rejects to file defs/gmake.mk.rej
```
