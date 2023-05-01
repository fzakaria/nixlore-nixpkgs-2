From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: networkmanager-sstp
Date: Mon, 01 May 2023 15:13:06 +0000
Message-ID: <229306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229306
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
src/nm-sstp-pppd-plugin.c:31:10: fatal error: pppd/chap-new.h: No such file or directory
   31 | #include <pppd/chap-new.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:1432: src/nm_sstp_pppd_plugin_la-nm-sstp-pppd-plugin.lo] Error 1
make[2]: Leaving directory '/build/NetworkManager-sstp-1.3.1'
make[1]: *** [Makefile:1596: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-sstp-1.3.1'
make: *** [Makefile:886: all] Error 2
error: builder for '/nix/store/kznx6s5h5yr39h5b017c4p0hfz7zcjvy-NetworkManager-sstp-gnome-1.3.1.drv' failed with exit code 2;
       last 10 log lines:
       >   CC       src/nm_sstp_pppd_plugin_la-nm-sstp-pppd-plugin.lo
       > src/nm-sstp-pppd-plugin.c:31:10: fatal error: pppd/chap-new.h: No such file or directory
       >    31 | #include <pppd/chap-new.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:1432: src/nm_sstp_pppd_plugin_la-nm-sstp-pppd-plugin.lo] Error 1
       > make[2]: Leaving directory '/build/NetworkManager-sstp-1.3.1'
       > make[1]: *** [Makefile:1596: all-recursive] Error 1
       > make[1]: Leaving directory '/build/NetworkManager-sstp-1.3.1'
       > make: *** [Makefile:886: all] Error 2
       For full logs, run 'nix log /nix/store/kznx6s5h5yr39h5b017c4p0hfz7zcjvy-NetworkManager-sstp-gnome-1.3.1.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229306
