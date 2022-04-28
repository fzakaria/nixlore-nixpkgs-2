From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.6.10 -> 0.4.7.7
Date: Thu, 28 Apr 2022 09:59:29 +0000
Message-ID: <170682.c1111999609@nixpkgs.nixlore.dev>
In-Reply-To: <170682@nixpkgs.nixlore.dev>
References: <170682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170682#issuecomment-1111999609
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro the aarch64 test failures seen on ofborg:

```
sandbox/open_filename: [forking]
  FAIL src/test/test_sandbox.c:158: open: Operation not permitted [1]
  [open_filename FAILED]
sandbox/opendir_dirname: [forking]
  FAIL src/test/test_sandbox.c:264: opendir: Operation not permitted [1]
  [opendir_dirname FAILED]
sandbox/openat_filename: [forking]
  FAIL src/test/test_sandbox.c:242: openat: Operation not permitted [1]
  [openat_filename FAILED]
sandbox/chmod_filename: [forking]
  FAIL src/test/test_sandbox.c:184: chmod: Operation not permitted [1]
  [chmod_filename FAILED]
sandbox/chown_filename: [forking]
  FAIL src/test/test_sandbox.c:202: chown: Operation not permitted [1]
  [chown_filename FAILED]
sandbox/rename_filename: [forking]
  FAIL src/test/test_sandbox.c:222: rename: Operation not permitted [1]
  [rename_filename FAILED]
```
