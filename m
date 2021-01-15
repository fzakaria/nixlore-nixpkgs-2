From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Fri, 15 Jan 2021 22:46:17 +0000
Message-ID: <109479.c761236613@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-761236613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109479` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- coq_8_13: log was empty

We should probably mark this as broken:
```
  checkdir error:  cannot create coq-8.13.0/test-suite/misc/deps/+?+?
                   Illegal byte sequence
                   unable to process coq-8.13.0/test-suite/misc/deps/+?+?/.
  checkdir error:  cannot create coq-8.13.0/test-suite/misc/deps/+?+?
                   Illegal byte sequence
                   unable to process coq-8.13.0/test-suite/misc/deps/+?+?/+?+?.v.
  checkdir error:  cannot create coq-8.13.0/test-suite/misc/deps/+?+?
                   Illegal byte sequence
                   unable to process coq-8.13.0/test-suite/misc/deps/+?+?/+?+?.v.
  do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/V8.13.0.zip
```
