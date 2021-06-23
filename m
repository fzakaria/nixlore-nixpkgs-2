From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack on Wayland doesn't show the window
Date: Wed, 23 Jun 2021 14:31:27 +0000
Message-ID: <127912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127912
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Starting slack doesn't show the window in 8 out of 10 runs
```log
[112162:0623/160905.144688:WARNING:wayland_drm.cc(68)] Failed to get drm magic
[112198:0623/160905.222073:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[112198:0623/160905.224350:ERROR:viz_main_impl.cc(160)] Exiting GPU process due to errors during initialization
[112212:0623/160905.270720:ERROR:gpu_init.cc(440)] Passthrough is not supported, GL is swiftshader
[112212:0623/160905.276881:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
```
**To Reproduce**
Steps to reproduce the behavior:
1. `result/bin/slack --enable-logging --enable-features=UseOzonePlatform --ozone-platform=wayland`

**Expected behavior**
Slack window should open

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@mmahut

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-rc7, NixOS, 21.11.20210621.7e567a3 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(ymatsiuk): `""`
 - channels(root): `"nixos-21.11pre297098.7e567a3d092"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: slack
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127912
