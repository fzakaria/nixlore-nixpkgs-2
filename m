From: "f0086" <f0086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goldendict segfault
Date: Fri, 04 Dec 2020 12:11:46 +0000
Message-ID: <105872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105872
X-GitHub-Login: f0086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ goldendict 
No favorities file found
Load done
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
getResource: gdlookup://localhost?blank=1
scheme: gdlookup
host: localhost
getResource: gdlookup://localhost?word=Welcome!&group=4294967295
scheme: gdlookup
host: localhost
In-place finish.
getResource: gdlookup://localhost?blank=1
scheme: gdlookup
host: localhost
Segmentation fault (core dumped)
$ 
```

**To Reproduce**
Steps to reproduce the behavior:
1. install goldendict
2. reboot the system
3. start goldendict

**Expected behavior**
goldendict runs without a segfault.

**Notify maintainers**
@gebner @astsmtl @sikmir 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.03.3316.0f8a31b992b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3316.0f8a31b992b, nixos-hardware"`
 - channels(aaron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105872
