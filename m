From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: init at 1.3-dev
Date: Wed, 19 Oct 2022 03:22:05 +0000
Message-ID: <183469.c1283362528@nixpkgs.nixlore.dev>
In-Reply-To: <183469@nixpkgs.nixlore.dev>
References: <183469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183469#issuecomment-1283362528
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the build is trying to pull in stuff via git:

```
error: builder for '/nix/store/qjin4va0and52b0772avicccp4r1zk4w-source.drv' failed with exit code 1;
       last 9 log lines:
       > exporting https://github.com/alire-project/alire.git (rev 8f44a810) into /nix/store/7v9gi6nfqw85rcn02qy7d2m4kaqy919k-source
       > Initialized empty Git repository in /nix/store/7v9gi6nfqw85rcn02qy7d2m4kaqy919k-source/.git/
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > Unable to checkout 8f44a810 from https://github.com/alire-project/alire.git.
       For full logs, run 'nix log /nix/store/qjin4va0and52b0772avicccp4r1zk4w-source.drv'.
error: 1 dependencies of derivation '/nix/store/gdhlfbxdipqy682vr5lg87jl4azszp8q-alire-1.3-dev-2022-06-24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mj264ih3111v3in38ylkb5088d5plg4-review-shell.drv' failed to build
```
