From: "bppdddqqqq" <bppdddqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-music-kontrollers.sherlock
Date: Sun, 04 Jun 2023 16:46:04 +0000
Message-ID: <235944.c1575635444@nixpkgs.nixlore.dev>
In-Reply-To: <235944@nixpkgs.nixlore.dev>
References: <235944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235944#issuecomment-1575635444
X-GitHub-Login: bppdddqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is also prevalent on `open-music-kontrollers.synthpod` package

```
error: builder for '/nix/store/85h46kafmsb5rwi8p4qgych4n3cx0rr7-synthpod-unstable-2021-10-22.drv' failed with exit code 1;
       last 10 log lines:
       >    12 | #include "serd/serd.h"
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > [71/158] Compiling C object sandbox_ui.lv2/libsbox_master.a.p/sandbox_master.c.o
       > [72/158] Compiling C object sandbox_ui.lv2/libsbox_slave.a.p/sandbox_slave.c.o
       > ../sandbox_ui.lv2/sandbox_slave.c: In function '_file_read':
       > ../sandbox_ui.lv2/sandbox_slave.c:323:9: warning: ignoring return value of 'read' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   323 |         read(fd, buf, *len);
       >       |         ^~~~~~~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/85h46kafmsb5rwi8p4qgych4n3cx0rr7-synthpod-unstable-2021-10-22.drv'.
```
