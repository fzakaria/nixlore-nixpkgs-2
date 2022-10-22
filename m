From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus navigates folders very slowly and ignores theming
Date: Sat, 22 Oct 2022 09:39:15 +0000
Message-ID: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest unstable version of nautilus is opening folders very slowly for me and also ignores system theming. I'm using dwm and lightdm. The problem appeared between fd54651f5ffb4a36e8463e0c327a78442b26cbe7 and 32096899af23d49010bd8cf6a91695888d9d9e73.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11.20221018.3209689`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nix-ld, nixos, nixos-hardware, nixos_21.11-21.11, unstable"`
 - nixpkgs: `/nix/store/9kmadlrpp8w5vqk76nrcf948lsx2b1k1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197188
