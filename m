From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.zelus{,-gtk}: init at 2.2
Date: Wed, 04 Oct 2023 06:07:09 +0000
Message-ID: <256411.c1746194996@nixpkgs.nixlore.dev>
In-Reply-To: <256411@nixpkgs.nixlore.dev>
References: <256411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256411#issuecomment-1746194996
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's happening here, but I'm getting this error when trying to build `zelus`:

```
error: builder for '/nix/store/qa6pwfspkrhmfg9l3fmc2r0ag5agy8cc-ocaml4.14.1-zelus-2.2.drv' failed with exit code 127;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0s6h0w1lbvkbymc2wfafwi42s2klzhll-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > configure flags: --prefix=/nix/store/rgw426xgsd8rpfy4zv0hhjj7r2kcn3zv-ocaml4.14.1-zelus-2.2
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1291: ./configure: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/qa6pwfspkrhmfg9l3fmc2r0ag5agy8cc-ocaml4.14.1-zelus-2.2.drv'.
```
