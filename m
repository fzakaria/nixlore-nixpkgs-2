From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.0.6 -> 4.1.3
Date: Thu, 06 May 2021 08:10:30 +0000
Message-ID: <121893.c833324518@nixpkgs.nixlore.dev>
In-Reply-To: <121893@nixpkgs.nixlore.dev>
References: <121893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121893#issuecomment-833324518
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build
```
Warning: Xorg binary not found, assuming the wrapper is needed!
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/bin
copying fs/bin/xpra_Xdummy -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/bin (0o755)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/bin/xpra_Xdummy, 0o755)
copying fs/etc/xpra/xorg.conf -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/xpra (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/xpra/xorg.conf, 0o644)
copying fs/etc/xpra/xorg-uinput.conf -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/xpra (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/xpra/xorg-uinput.conf, 0o644)
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/X11
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/X11/xorg.conf.d
copying fs/etc/X11/xorg.conf.d/90-xpra-virtual.conf -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/X11/xorg.conf.d/ (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/X11/xorg.conf.d/90-xpra-virtual.conf, 0o644)
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/pam.d
copying fs/etc/pam.d/xpra -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/pam.d (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/pam.d/xpra, 0o644)
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/default
copying fs/etc/sysconfig/xpra -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/default (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/default/xpra, 0o644)
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/init.d
copying fs/etc/init.d/xpra -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/init.d (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/init.d/xpra, 0o644)
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/dbus-1
creating build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/dbus-1/system.d
copying fs/etc/dbus-1/system.d/xpra.conf -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/dbus-1/system.d (0o644)
chmod(build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/etc/dbus-1/system.d/xpra.conf, 0o644)
./docs               -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/share/doc/xpra
./docs/Build         -> build/bdist.linux-x86_64/wheel/xpra-4.1.3.data/data/share/doc/xpra/Build
  MacOS.md             -> MacOS.html
error: [Errno 2] No such file or directory: 'pandoc'
