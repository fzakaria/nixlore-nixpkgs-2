From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 15:47:17 +0000
Message-ID: <212032.c1399525227@nixpkgs.nixlore.dev>
In-Reply-To: <212032@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#issuecomment-1399525227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests fail with:

```
/nix/store/5gv5js1wm7ff474s754krk17dzq392g7-fwupd-1.8.9-installedTests/libexec/installed-tests/fwupd/acpi-dmar-self-test: error while loading shared libraries: libfwupdplugin.so: cannot open shared object file: No such file or directory
FAIL: fwupd/fwupd.test (Child process exited with code 127)
Running test: fwupd/fwupdmgr-p2p.test
Starting P2P daemon...
/nix/store/c5hkxijdxggji933pm5bzlgfly6g9mrp-fwupd-1.8.9/libexec/fwupd/fwupd: error while loading shared libraries: libfwupdengine.so: cannot open shared object file: No such file or directory
Executing: fwupd/fwupdmgr-p2p.test
Executing: fwupd/fwupdmgr-p2p.test
Executing: fwupd/fwupdmgr-p2p.test
Executing: fwupd/fwupdmgr-p2p.test
```
