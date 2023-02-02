From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: veusz: build failure
Date: Thu, 02 Feb 2023 00:39:50 +0000
Message-ID: <214079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214079
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```
  environment.systemPackages = [
    pkgs.veusz
  ];
```

### Build log
```
/nix/store/y2akhxn6qrn4bksfqzbvi1b9f4m4mfq0-python3.10-sip-4.19.25/bin/sip -c build/temp.linux-x86_64-cpython-310/sip-threed -n PyQt5.sip -t Qt_5_15_0 -t WS_X11 -I /nix/store/ygw4lnxa1j2168rh12n3nvnwbw6m3iwh-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings veusz/helpers/src/threed/threed.sip
sip: /nix/store/ygw4lnxa1j2168rh12n3nvnwbw6m3iwh-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings/QtCore/QtCoremod.sip:23: syntax error
error: command '/nix/store/y2akhxn6qrn4bksfqzbvi1b9f4m4mfq0-python3.10-sip-4.19.25/bin/sip' failed with exit code 1
error: builder for '/nix/store/9bw97ri94i9jcmmpabjkpfrrlmskgaaj-veusz-3.3.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/jdjnq4vkqpccq84pxik688370wh1nvhq-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vxb38jbh1qx82vdvkz7klg4583zyxv57-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7y739nxfhc50i6dqiblma2x7sd9hnrax-veusz-3.3.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zb9829fbxsqx0jnx9flbi7cqbqn6dmzd-nixos-system-nixos-22.11.2179.0218941ea68.drv' failed to build

```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@laikq 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.2179.0218941ea68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214079
