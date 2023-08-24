From: "THERAAB" <THERAAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vmware-horizon-client crashes when triggering browser/firefox
Date: Thu, 24 Aug 2023 11:38:06 +0000
Message-ID: <251148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251148
X-GitHub-Login: THERAAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening a vmware-view server connection it crashes with message like the below. It appears to be trying to trigger a call to my default browser (firefox) but is unable to start it

XPCOMGlueLoad error for file /nix/store/lxvr36j5wh5x6j3pm0hr6fwg8k7fhpn5-firefox-116.0.3/lib/firefox/libxul.so:
/nix/store/lxvr36j5wh5x6j3pm0hr6fwg8k7fhpn5-firefox-116.0.3/lib/firefox/libxul.so: undefined symbol: png_get_next_frame_delay_num, version PNG16_0
Couldn't load XPCOM.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start vmware-view
2. Try to launch a vmware-view server connection, for example desktopauth.citi.com
3. Crash

### Expected behavior
Not crashing :)

### Notify maintainers
@flokli @buckley310 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.05 (Stoat), 23.05.20230822.a16f7eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/jzj4v4cm2z5l40bi7pi36fv1vf6i68d3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251148
