From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xonsh: captured subproc is not capturing
Date: Wed, 14 Dec 2022 11:46:08 +0000
Message-ID: <206062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206062
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
- Upstream issue: https://github.com/xonsh/xonsh/issues/5003
Since the issue seems to be specific to NixOS, let's track it here.

### Steps To Reproduce
```xonsh
$ !(echo hi) == 'hi\\\\n'
hi
False

$ !(echo hi).out == 'hi\\\\n'
hi
False
```

### Expected behavior
The two commands above should only print "True".

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Tested on xonsh 0.13.3 and 0.13.4

### Notify maintainers
@spwhitt @vrthra 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05.20221213.1710ed1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/store/dk1bqlz87dzsd8g4fq92pscgd60ji2vr-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206062
