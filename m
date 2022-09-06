From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: fix broken build, reduce build time
Date: Tue, 06 Sep 2022 04:59:41 +0000
Message-ID: <189957.c1237660296@nixpkgs.nixlore.dev>
In-Reply-To: <189957@nixpkgs.nixlore.dev>
References: <189957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189957#issuecomment-1237660296
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[illustris@desktop:~/src/nixpkgs]$ nix-build nixos/release-combined.nix -A nixos.proxmoxImage
trace: warning: system.stateVersion is not set, defaulting to 22.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/83931m6cw68way2l3n1xzafma740p3dz-proxmox-nixos-22.11pre-git
```
