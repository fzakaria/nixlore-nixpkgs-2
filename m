From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox vaapi (mesa, amdgpu and intel)
Date: Sun, 13 Nov 2022 20:30:52 +0000
Message-ID: <201074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201074
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox vaapi is not working due to failing glxtest.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install Firefox (and enable opengl)
2. start firefox
3. see "[GFX1-]: glxtest: VA-API test failed: failed to initialise VAAPI connection."
4. or in "about:support" see

### Expected behavior
Firefox should (and I believe previously did) work with vaapi.

### Additional context
The same happens on an amd system and an intel system.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221109.fa84271`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/jwflld59nwqpm9hqn804bxaf7hwli33x-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201074
