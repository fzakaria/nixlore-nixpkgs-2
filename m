From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains JDK does not support JCEF
Date: Thu, 17 Feb 2022 13:29:48 +0000
Message-ID: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The JetBrains JDK seems to be built without JCEF support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run something (e.g. Intellij) with the JetBrains JDK
2. Expect JCEF to work.
3. It doesn't.

### Expected behavior
JCEF should be supported.

### Additional context
This is probably the cause of #143122, #109347 and #150579.

### Notify maintainers

@edwtjo @petabyteboy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(niko): `""`
 - channels(root): `"android, nix-ld, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160468
