From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: psst missing desktop entry
Date: Tue, 30 Aug 2022 11:48:29 +0000
Message-ID: <188953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188953
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to launch `psst-gui` from my application launcher due to it missing the [`psst.desktop`](https://github.com/jpochyla/psst/blob/master/.pkg/psst.desktop) entry

### Notify maintainers
@vbrandl & @peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10, NixOS, 22.11 (Raccoon), 22.11.20220809.36cc29d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.0pre20220810_8f3fdef`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/nix/store/5yyw0c73qqqqy3brz1ny4vm0fz72jj79-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188953
