From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-mozc-2.23.2815.102 fails to build on current unstable
Date: Thu, 06 Aug 2020 11:42:34 +0000
Message-ID: <94782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94782
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I was trying to upgrade my system to latest unstable when I encountered this error:
```
error: --- Error ---------------------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/4akxpw50h059071m68rm96qi3jmdv7zi-ibus-mozc-2.23.2815.102.drv' failed with exit code 1; last 10 log lines:
    File "build_mozc.py", line 854, in BuildMain
      BuildWithNinja(options, targets)
    File "build_mozc.py", line 828, in BuildWithNinja
      RunOrDie([ninja, '-C', build_arg] + ninja_targets)
    File "/build/source/src/build_tools/util.py", line 99, in RunOrDie
      '==========']))
  build_tools.util.RunOrDieError: 
  ==========
   ERROR: ninja -C out_linux/Release ibus_mozc mozc_emacs_helper mozc_server mozc_tool mozc_renderer
  ==========
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94782
