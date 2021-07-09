From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Fri, 09 Jul 2021 20:24:20 +0000
Message-ID: <129669.c877437163@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-877437163
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that error looks the same 😞
<pre>
dyld: lazy symbol binding failed: Symbol not found: ___isOSVersionAtLeast
  Referenced from: /private/tmp/nix-build-python3-minimal-3.9.6.drv-0/Python-3.9.6/libpython3.9.dylib
  Expected in: flat namespace
dyld: Symbol not found: ___isOSVersionAtLeast
  Referenced from: /private/tmp/nix-build-python3-minimal-3.9.6.drv-0/Python-3.9.6/libpython3.9.dylib
  Expected in: flat namespace
/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin/bash: line 5: 42728 Abort trap: 6           DYLD_LIBRARY_PATH=/private/tmp/nix-build-python3-minimal-3.9.6.drv-0/Python-3.9.6 ./python.exe -E -S -m sysconfig --generate-posix-vars
generate-posix-vars failed
make: *** [Makefile:619: pybuilddir.txt] Error 1
builder for '/nix/store/znpdfwql7wqwbh6qv3rgman9aqkksfid-python3-minimal-3.9.6.drv' failed with exit code 2
</pre>
