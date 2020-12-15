From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.talloc does't build anymore
Date: Tue, 15 Dec 2020 14:59:46 +0000
Message-ID: <106953.c745348038@nixpkgs.nixlore.dev>
In-Reply-To: <106953@nixpkgs.nixlore.dev>
References: <106953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106953#issuecomment-745348038
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch. How do I reproduce this? `nix-build '<nixpkgs>' -A pkgs.pkgsCross.armv7l-hf-multiplatform.talloc`? that seems to want to recompile rather much...

The first error seems to be:
```
['/build/talloc-2.3.1/bin/.conf_check_78e1ce1f0b52866e5ac98c3def090143/testbuild/default/testprog']
from /build/talloc-2.3.1/buildtools/wafsamba: Test does not build: Traceback (most recent call last):
  File "/build/talloc-2.3.1/third_party/waf/waflib/Utils.py", line 828, in wrap
    return cache[k]
KeyError: (<samba_waf18.ConfigurationContext object at 0x7ffff69402b0>,)
```
does that mean anything to anyone?
