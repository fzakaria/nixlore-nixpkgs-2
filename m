From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser tab crashes on certain websites
Date: Sat, 02 Jan 2021 15:10:26 +0000
Message-ID: <108227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108227
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. visit https://www.tradingview.com/ with qutebrowser
2. tab then crashes and shows
```
Unable to load page
Error while opening https://www.tradingview.com/
Renderer process was killed
```
In stderr it outputs 
```
libpng warning: iCCP: known incorrect sRGB profile
[2369:2369:0102/160144.650878:ERROR:render_process_host_impl.cc(5024)] Terminating render process for bad Mojo message: Received bad user message: No binder found for interface blink.mojom.InstalledAppProvider for the frame/document scope
[2369:2369:0102/160144.651366:ERROR:bad_message.cc(27)] Terminating renderer for bad IPC message, reason 123
16:01:44 ERROR: Renderer process was killed
```
Not quite sure if its something wrong with webengine, or qutebrowser, or the nix-package.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - channels(afreak): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108227
