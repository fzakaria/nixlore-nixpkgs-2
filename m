From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.12.6 -> 4.13.0
Date: Mon, 05 Oct 2020 11:33:55 +0000
Message-ID: <99059.c703574268@nixpkgs.nixlore.dev>
In-Reply-To: <99059@nixpkgs.nixlore.dev>
References: <99059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99059#issuecomment-703574268
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/3a8hzlpnl3cw5aiqwkjmscgav7kmj9w6-samba-4.13.0.drv' failed with exit code 2; last 10 log lines:
          ~~  ^
  ../../source3/libsmb/libsmb_stat.c:116:6: error: no member named 'st_mtim' in 'struct stat'
          st->st_mtim = stex->st_ex_mtime;
          ~~  ^
  6 errors generated.

  Waf: Leaving directory `/private/var/folders/w6/lfmbqhj93sz3vsx1zxtktjj0000111/T/nix-build-samba-4.13.0.drv-0/samba-4.13.0/bin/default'
  Build failed
   -> task in 'smbclient.objlist' failed with exit status 1 (run with -v to display more information)
  make: *** [Makefile:7: all] Error 1
cannot build derivation '/nix/store/kwxdiq6zl9n2bvd0nsw9fg1rqcvhav41-enum4linux-0.8.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5gfcl990chx6m6y94dc2vsrqq50ajwc0-python2.7-pysmbc-1.0.21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/31q5i5iirnv5fhmy0jbdadg12rmpfxkn-python3.7-pysmbc-1.0.21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8pg83k9ad8f3v8fsdx77615fj5rpwz96-python3.8-pysmbc-1.0.21.drv': 1 dependencies couldn't be built
builder for '/nix/store/56h7kgw14388d9awr6kh9hm26gnr3x2p-samba-4.13.0.drv' failed with exit code 2; last 10 log lines:
          ~~  ^
  ../../source3/libsmb/libsmb_stat.c:116:6: error: no member named 'st_mtim' in 'struct stat'
          st->st_mtim = stex->st_ex_mtime;
          ~~  ^
  6 errors generated.

  Waf: Leaving directory `/private/var/folders/w6/lfmbqhj93sz3vsx1zxtktjj0000111/T/nix-build-samba-4.13.0.drv-0/samba-4.13.0/bin/default'
  Build failed
   -> task in 'smbclient.objlist' failed with exit status 1 (run with -v to display more information)
  make: *** [Makefile:7: all] Error 1
cannot build derivation '/nix/store/x3mxr3kv4183na4kqjgi979nf76szzhp-env.drv': 6 dependencies couldn't be built
[1 built (2 failed), 205 copied (1044.2 MiB), 201.2 MiB DL]
error: build of '/nix/store/x3mxr3kv4183na4kqjgi979nf76szzhp-env.drv' failed
```
