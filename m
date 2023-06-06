From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libssh2: propagate openssl
Date: Tue, 06 Jun 2023 12:11:05 +0000
Message-ID: <236082.r1465032458@nixpkgs.nixlore.dev>
In-Reply-To: <236082@nixpkgs.nixlore.dev>
References: <236082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236082#pullrequestreview-1465032458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
 ▶ cat result-dev/lib/pkgconfig/libssh2.pc
###########################################################################
# libssh2 installation details
###########################################################################

prefix=/nix/store/l4jh5c7bcyinkzb6dvizy9xhqznikcmw-libssh2-1.11.0
exec_prefix=${prefix}
libdir=/nix/store/l4jh5c7bcyinkzb6dvizy9xhqznikcmw-libssh2-1.11.0/lib
includedir=/nix/store/kbilbx2fcyfjlwx2l19xyrky1pvmr027-libssh2-1.11.0-dev/include

Name: libssh2
URL: https://www.libssh2.org/
Description: Library for SSH-based communication
Version: 1.11.0
Requires.private: libssl libcrypto zlib
Libs: -L${libdir} -lssh2  -lssl -lcrypto
Libs.private:  -lssl -lcrypto
Cflags: -I${includedir}
```

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
