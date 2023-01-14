From: "AnzenKodo" <AnzenKodo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter Notebook with WolframEngine: Qt issued a fatal error: This application failed to start because no Qt platform plugin could be initialized.
Date: Sat, 14 Jan 2023 18:39:13 +0000
Message-ID: <210743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210743
X-GitHub-Login: AnzenKodo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using wolframlanguage13.1 in jupyter notebook but whenever try to start jupyter noteboot, it gives this error:
```
Kernel started: 225f453b-469e-4f45-8620-45b2d91a492f, name: wolframlanguage13.1
Qt issued a fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, xcb.


Qt tried to load plugins from:
/nix/store/77qw0bbr8cjpn9pbz6jhaffl3xggjcfx-wolfram-engine-13.1.0/libexec/WolframEngine/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/77qw0bbr8cjpn9pbz6jhaffl3xggjcfx-wolfram-engine-13.1.0/libexec/WolframEngine/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/77qw0bbr8cjpn9pbz6jhaffl3xggjcfx-wolfram-engine-13.1.0/libexec/WolframEngine
/nix/store/77qw0bbr8cjpn9pbz6jhaffl3xggjcfx-wolfram-engine-13.1.0/libexec/WolframEngine/Executables/WolframPlayer: line 154: 12602 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
[W 00:08:00.598 NotebookApp] Timeout waiting for kernel_info reply from 225f453b-469e-4f45-8620-45b2d91a492f
```

### Steps To Reproduce
1. Install Jupyter notebook
2. Install wolfram engine
3. Install this with 1 method: https://github.com/WolframResearch/WolframLanguageForJupyter
4. Start Jupyter Notebook and select wolfram 

### Expected behavior
Wolfram should run on Jupyter notebook

### Metadata

```console
this path will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux
copying path '/nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05pre441903.0f213d0fee8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(ramen): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210743
