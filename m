From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rendering issues with anki/anki-bin
Date: Thu, 22 Jul 2021 11:45:12 +0000
Message-ID: <131063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131063
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In anki, most labels in the main window aren't rendered.
In anki-bin the label heights are wrong, and the card browser has black fringes / the click area of the buttons does not coincide with their labels.

**Screenshots**
![image](https://user-images.githubusercontent.com/4025991/126633846-b38d7b84-779f-4e02-ae3d-9dfc656c6f43.png)
![image](https://user-images.githubusercontent.com/4025991/126633884-6bffed73-9ae8-4c46-a6b8-1d05812a8e5f.png)

**Notify maintainers**

@atemu
@oxij
@Profpatsch

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.14-zen1, NixOS, 21.11pre303315.16105403bdd (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.11pre303315.16105403bdd, nixos-stable-20.03.3328.6d1a044fc9f, nixos-unstable-21.11pre301044.87807e64a5e"`
 - channels(hiro): `"nixos-21.11pre301044.87807e64a5e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131063
