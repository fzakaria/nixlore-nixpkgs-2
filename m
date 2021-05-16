From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard: Changing `listenPort` has no effect
Date: Sun, 16 May 2021 21:19:03 +0000
Message-ID: <123293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123293
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 20.09, steps to reproduce the behavior:

1. After setting up wireguard, change `networking.wireguard.interfaces."wg0".listenPort` to another port
2. `nixos-rebuild switch`

`wg` still shows the old port:

```
interface: wg0
  listening port: ...old port here..
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123293
