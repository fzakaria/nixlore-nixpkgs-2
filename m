From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ungoogled Chromium does not run under Wayland
Date: Mon, 08 Nov 2021 05:52:48 +0000
Message-ID: <145032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145032
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% chromium-browser --enable-features=UseOzonePlatform --ozone-platform=wayland
Окно или вкладка откроются в текущем сеансе браузера.
suhr@nixos:~/ > [12272:12272:0100/000000.513475:ERROR:gpu_init.cc(453)] Passthrough is not supported, GL is egl, ANGLE is 
[12272:12272:0100/000000.522948:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
```

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixos-21.11pre328987.c935f5e0add"`
 - channels(suhr): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

@squalus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145032
