From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: qemu 6.2.0 -> 7.0.0 and fix failing build
Date: Mon, 22 Aug 2022 09:12:48 +0000
Message-ID: <187693.c1222076372@nixpkgs.nixlore.dev>
In-Reply-To: <187693@nixpkgs.nixlore.dev>
References: <187693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187693#issuecomment-1222076372
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/proxmox-kvm]$ nix-build nixos/release-combined.nix -A nixos.proxmoxImage
trace: warning: system.stateVersion is not set, defaulting to 22.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/bwc7fbyjb5zbkbzs6917h5rrjwchsdgp-proxmox-nixos-22.11pre-git
```
