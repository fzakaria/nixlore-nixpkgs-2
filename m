From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird 115 calendar not visible
Date: Mon, 24 Jul 2023 23:20:54 +0000
Message-ID: <245263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245263
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I open thunderbird 115, the calendar is not visible.  

There's a [thunderbird bug](https://bugzilla.mozilla.org/show_bug.cgi?id=1843007) about it, a problem in the upstream libicu I think.  They are using a patched libicu.  

### Steps To Reproduce

1. install thunderbird from unstable
2. look at the calendar
3. nothing
4. go back to stable thunderbird
5. calendar events visible.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/157330/028431ed-e766-442d-81d1-deb70aa9064a)

### Additional context
See above, thunderbird bug, libicu.  

### Notify maintainers
@lovesegfault @pierron @vcunat

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.20230713.fcc147b`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - nixpkgs: `not found`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245263
