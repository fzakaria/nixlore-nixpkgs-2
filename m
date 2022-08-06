From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] nixos/proxmox-image: fix broken build
Date: Sat, 06 Aug 2022 17:54:43 +0000
Message-ID: <185440.c1207255432@nixpkgs.nixlore.dev>
In-Reply-To: <185440@nixpkgs.nixlore.dev>
References: <185440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185440#issuecomment-1207255432
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@illustris-thinkpad:~/src/nixpkgs/.worktree/backport-pve]$ nix run github:nix-community/nixos-generators -- -f proxmox -I nixpkgs=$PWD
trace: warning: system.stateVersion is not set, defaulting to 22.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/sjx1ivrzh9ffkf787gg0n6998ki3snbr-proxmox-nixos-22.05pre-git/vzdump-qemu-nixos-22.05pre-git.vma.zst
```
