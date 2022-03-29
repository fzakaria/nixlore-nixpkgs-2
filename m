From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2022.02.23-12.12.12 -> 2022.03.26-18.47.08
Date: Tue, 29 Mar 2022 02:02:46 +0000
Message-ID: <166149.c1081321748@nixpkgs.nixlore.dev>
In-Reply-To: <166149@nixpkgs.nixlore.dev>
References: <166149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166149#issuecomment-1081321748
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fail log:

```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/gordias/.cache/nixpkgs-review/pr-166149/build.nix
error: builder for '/nix/store/rim289srkx6476saxl295r4hk9953zyw-graalvm11-ce.drv' failed with exit code 1;
       last 10 log lines:
       >     yield ELFFile(stream)
       >   File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 73, in __init__
       >     self._identify_file()
       >   File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 482, in _identify_file
       >     elf_assert(magic == b'\x7fELF', 'Magic number does not match')
       >   File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/common/utils.py", line 77, in elf_assert
       >     _assert_with_exception(cond, msg, ELFError)
       >   File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/common/utils.py", line 114, in _assert_with_exception
       >     raise exception_type(msg)
       > elftools.common.exceptions.ELFError: Magic number does not match
       For full logs, run 'nix log /nix/store/rim289srkx6476saxl295r4hk9953zyw-graalvm11-ce.drv'.
error: 1 dependencies of derivation '/nix/store/mm8fsnmbsv9jsj1hkzqnvb06wbpwxcrg-clojure-lsp-2022.03.26-18.47.08.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c0jmpmimnq8ymk5p8y337sgfx9vhdhwr-review-shell.drv' failed to build
```
