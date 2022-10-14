From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager pulls in gtk3+ by default, can't seem to disable it either
Date: Fri, 14 Oct 2022 23:55:02 +0000
Message-ID: <196067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196067
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

see: #164531

I have this in my nixos config:

```
networking.networkmanager.plugins = lib.mkForce [];
```

yet I can see NM pulling in OpenConnect and GTK3.

I think we should reconsider if NM Should pull in GTK3 by default, and make it easier (possible?) to actually disable these plugins. (Apologies if I'm just missing something obvious here)

cc: @jtojnar

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to use NM with GTK3

### Expected behavior
It's possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196067
