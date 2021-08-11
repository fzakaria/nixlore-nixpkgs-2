From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: 2.4pre20210707_02dd6bb -> 2.4pre20210802_47e96bb
Date: Wed, 11 Aug 2021 03:03:28 +0000
Message-ID: <132739.c896463219@nixpkgs.nixlore.dev>
In-Reply-To: <132739@nixpkgs.nixlore.dev>
References: <132739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132739#issuecomment-896463219
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it might just be my machine. but this is the output I had
```
  deleting '/private/tmp/nix-build-nix-2.4pre20210802_47e96bb.drv-0/nix-test/tests/user-envs/store/trash
    deleting unused links...
    note: currently hard linking saves 0.00 MiB
    29 store paths deleted, 0.02 MiB freed
    + test -e /private/tmp/nix-build-nix-2.4pre20210802_47e96bb.drv-0/nix-test/tests/user-envs/store/xxfy9
    + '[' -e /private/tmp/nix-build-nix-2.4pre20210802_47e96bb.drv-0/nix-test/tests/user-envs/store/mqixx4
    + nix-env -e '*'
    uninstalling 'foo-1.0'
    uninstalling 'bar-0.1'
    error: unexpected EOF reading a line
```
