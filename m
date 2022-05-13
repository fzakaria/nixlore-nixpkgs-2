From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wezterm: libEGL.so: libEGL.so: cannot open shared object file: No such file or directory
Date: Fri, 13 May 2022 15:27:28 +0000
Message-ID: <172878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172878
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to run wezterm or wezterm-gui, I get this message:
```
 2022-05-13T15:21:05.198Z INFO  wezterm_mux_server_impl::local > setting up /run/user/30386/wezterm/gui-sock-9313
 2022-05-13T15:21:05.214Z ERROR wezterm_gui::frontend          > Failed to create window: with_egl_lib failed: with_egl_lib(libEGL.so.1) failed: egl GetDisplay: Failed but with error code: SUCCESS, libEGL.so: libEGL.so: cannot open shared object file: No such file or directory, with_egl_lib(libEGL.so.1) failed: egl GetDisplay: Failed but with error code: SUCCESS, libEGL.so: libEGL.so: cannot open shared object file: No such file or directory
```
### Notify maintainers

@SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172878
