From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox wayland crashes if I try to open an extension popup in the extra menu
Date: Sat, 23 Jul 2022 14:08:23 +0000
Message-ID: <182584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182584
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open firefox-wayland
2. Resize the window so that it is ~ 1/4 of the screen
3. Put some items in the extra menu
4. Open the extra menu
5. Left click on a item in the extra menu to crash firefox

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Firefox running on XWayland do not seem to have this problem. Also the crash sender does not seem to work at the moment.
```
; firefox                                                                                                                                                                                                                            # zsh 
def-matcher: command not found
Missing chrome or resource URL: resource://gre/modules/UpdateListener.jsm
**
Gdk:ERROR:../gdk/wayland/gdkwindow-wayland.c:2231:rect_anchor_to_anchor: code should not be reached
Bail out! Gdk:ERROR:../gdk/wayland/gdkwindow-wayland.c:2231:rect_anchor_to_anchor: code should not be reached
Redirecting call to abort() to mozalloc_abort

ExceptionHandler::GenerateDump cloned child 20161
ExceptionHandler::WaitForContinueSignal waiting for continue signal...
ExceptionHandler::SendContinueSignalToChild sent continue signal to child
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
```
### Notify maintainers 
@mweinelt @lovesegfault 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.4, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/hcsl8zxvg8jnncid40xnm3drlvdcqd4c-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182584
