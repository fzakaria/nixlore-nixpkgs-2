From: "daristo" <daristo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: gpu rasterization and hardware acceleration broken
Date: Thu, 09 Sep 2021 21:42:57 +0000
Message-ID: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232
X-GitHub-Login: daristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GPU rasterization and all other features concerning the hardware accelerated part of the browser are disabled and unable to be turned on.The brave://gpu page shows that no graphics processor is detected. This behaviour started with 1.29 version
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the latest version of brave
2. Turn on the required flags (though on the other browsers this was not needed, except for video acceleration)
3. Check the gpu report in chrome://gpu

### Expected behavior
GPU rasterization and hardware acceleration should work as expected.

### Screenshots
![image](https://user-images.githubusercontent.com/20648137/132766486-ba77a708-2f13-4e8f-bba5-96c7c55269f8.png)

### Additional context
This issue only appears on brave. I tested chromium and vivaldi, both work as expected
### Notify maintainers

@uskudnik  @rht  @JeffLabonte  @nasirhm
### Metadata
Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.14.1-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre313466.bc06c93905f, nixos-hardware"`
 - channels(danyeet): `"home-manager, nixos-21.11pre311431.88226ea038e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137232
