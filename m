From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release: add proxmox LXC and VMA
Date: Tue, 28 Jun 2022 07:12:07 +0000
Message-ID: <172076.c1168323755@nixpkgs.nixlore.dev>
In-Reply-To: <172076@nixpkgs.nixlore.dev>
References: <172076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172076#issuecomment-1168323755
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/proxmox-kvm]$ nix-build ./nixos/release.nix -A proxmoxImage
trace: warning: system.stateVersion is not set, defaulting to 22.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/q30abjnd0h8fvb0cvvvgqsg9y5kl2y2i-proxmox-nixos-22.11pre-git
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/proxmox-kvm]$ nix-build ./nixos/release.nix -A proxmoxLXC
trace: warning: system.stateVersion is not set, defaulting to 22.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/fwvyckvy5mgzp8mwh1z7xr1h9a6vcds2-tarball
```
