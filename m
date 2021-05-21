From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmw aborts when running wizard or launcher binaries
Date: Fri, 21 May 2021 07:55:52 +0000
Message-ID: <123875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123875
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It seems the package openmw (morrowind game engine) is missing dependencies, maybe Qt related.

```
openmw-wizard 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

**To Reproduce**

Install openmw and run `openmw-wizard` or `openmw-launcher`, you don't need Morrowind asset files to run them.

**Expected behavior**

A window is opened.

**Notify maintainers**

- @abbradar 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre289339.83d907fd760 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre289339.83d907fd760"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123875
