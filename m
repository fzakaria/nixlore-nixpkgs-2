From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 10 Jan 2023 11:42:36 +0000
Message-ID: <205190.c1377130588@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1377130588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests [fail](https://hydra.nixos.org/build/204720675) with (at least) one particular random seed:
```
Using seed 13110, use `lib/path/tests/prop.sh 13110` to reproduce this result
lib/path/tests/prop.sh: line 82: ['']='': bad array subscript
```
(I could reproduce that on current master and on this merge commit introducing the test.)
