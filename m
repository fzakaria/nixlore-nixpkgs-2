From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS Browser source is transparent on wayland
Date: Mon, 30 Aug 2021 13:44:39 +0000
Message-ID: <136184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136184
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The browser source doesn't work on wayland (I don't know about X11).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add browser source
2. The obs page doesn't appear (the default URL)

![image](https://user-images.githubusercontent.com/26231126/131348194-5a3821b8-dc76-44cb-a383-3747ed427893.png)


### Expected behavior

Something like this:

![image](https://user-images.githubusercontent.com/26231126/131348153-17089892-28dc-4035-abb9-ee5d510ccf6d.png)

### Additional context

I asked to discord people in discord and here's what they had to to say: recent versions of libcef have problems and they recommended to use 4280. However, this version failed to build with a compilation error.

### Notify maintainers

@Munksgaard @jb55 @MP2E @V 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.05.2549.a1007637cea (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(nils): `""`
 - channels(root): `"nixos-21.05.2549.a1007637cea, nixos-unstable-21.11pre306003.c464dc811ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136184
