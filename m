From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bisq-desktop: BUG: Could not connect to running Tor: Error reply: Invalid key type
Date: Tue, 21 Sep 2021 08:15:28 +0000
Message-ID: <138786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138786
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
I update bisq 1.7.0 to 1.7.3 then launch fail with error `Sep-21 09:58:12.763 [NetworkNode-9999] ERROR b.n.p2p.network.TorNetworkNode: Could not connect to running Tor: Error reply: Invalid key type`

I check processes list and tor is launched fine by bisq. Also tried to clear `.tor` home directory.

Im running NixOS 21.05 with bisq from master branch or specific commit.

### Notify maintainers
@emmanuelrosa

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.05.3021.8b0b81dab17 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3021.8b0b81dab17, unstable-21.11pre299378.db6e089456c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138786
