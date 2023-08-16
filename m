From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape crashes when I save or open a file
Date: Wed, 16 Aug 2023 20:31:52 +0000
Message-ID: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title says Inkscape crashes (core dump) sporadically when I save or open a file.

### Additional context
Output from `coredumpctl info`: [http://ix.io/4DH5](http://ix.io/4DH5)
### Notify maintainers
@jtojnar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230815.8353344`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249616
