From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.adv_cmds: darwin.adv_cmds
Date: Sun, 08 Nov 2020 21:36:37 +0000
Message-ID: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `adv_cmds` (as a dependency of `darwin.cctools`) in the Github CI system, it fails:
```
…
6 warnings generated.
/private/tmp/nix-build-adv_cmds-osx-10.5.8.drv-0/adv_cmds-119
/private/tmp/nix-build-adv_cmds-osx-10.5.8.drv-0/adv_cmds-119/mklocale /private/tmp/nix-build-adv_cmds-osx-10.5.8.drv-0/adv_cmds-119
/private/tmp/nix-build-adv_cmds-osx-10.5.8.drv-0/adv_cmds-119
bsdmake: setrlimit: Invalid argument
builder for '/nix/store/x2zn339gffbyklr7zvqh21zpmbqqhyjf-adv_cmds-osx-10.5.8.drv' failed with exit code 2
```

This is the log file: https://github.com/entropia/tip-toi-reveng/runs/1371182797 (sorry for not providing a one-line reproducer, but I don’t actually have a OSX machine besides these CI runners…)

Google didn’t point to much, although others had that problem before, judging from this gist: https://gist.github.com/mitchty/6c9ac57a1e44b2ce9fb8061404fd4803
@mitchy, do you remember that issue, and could you fix it somehow?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103172
