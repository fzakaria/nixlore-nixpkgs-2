From: "howarddo2208" <howarddo2208@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neomutt
Date: Sat, 15 Jul 2023 04:53:07 +0000
Message-ID: <232074.c1636662149@nixpkgs.nixlore.dev>
In-Reply-To: <232074@nixpkgs.nixlore.dev>
References: <232074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232074#issuecomment-1636662149
X-GitHub-Login: howarddo2208
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't install neomutt on MacOS with home-manager too
```
ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
Undefined symbols for architecture x86_64:
  "_fmemopen", referenced from:
      _test_mutt_convert_file_to in mutt_convert_file_to.o
      _test_mutt_convert_file_from_to in mutt_convert_file_from_to.o
      _test_mutt_rfc822_read_line in mutt_rfc822_read_line.o
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:1709: test/neomutt-test] Error 1
error: builder for '/nix/store/md05gx1j52nlb3wi8xyvrjxfwc98glma-neomutt-20230512.drv' failed with exit code 2;
       last 10 log lines:
       > ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
       > ld: warning: directory not found for option '-L/nix/store/31zl3spxz18c13kr068a49yx2w07vwbw-neomutt-20230512/lib'
       > Undefined symbols for architecture x86_64:
       >   "_fmemopen", referenced from:
       >       _test_mutt_convert_file_to in mutt_convert_file_to.o
       >       _test_mutt_convert_file_from_to in mutt_convert_file_from_to.o
       >       _test_mutt_rfc822_read_line in mutt_rfc822_read_line.o
       > ld: symbol(s) not found for architecture x86_64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:1709: test/neomutt-test] Error 1
       For full logs, run 'nix-store -l /nix/store/md05gx1j52nlb3wi8xyvrjxfwc98glma-neomutt-20230512.drv'.
```
