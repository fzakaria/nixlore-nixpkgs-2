From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hardware.nvidia.powerManagement.enable` doesn't need `hardware.nvidia.prime.offload.enable`
Date: Mon, 27 Sep 2021 13:38:45 +0000
Message-ID: <139630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139630
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`hardware.nvidia.powerManagement.enable` doesn't need `hardware.nvidia.prime.offload.enable`.

According to the message of the assertion: "Fine-grained power management requires offload to be enabled", it may be a typo: `hardware.nvidia.powerManagement.finegrained` instead of `hardware.nvidia.powerManagement.enable`.

I have disable this assertion and used my laptop a few days, there's no problem.

### Expected behavior
`hardware.nvidia.powerManagement.enable` can be enabled when `hardware.nvidia.prime.offload.enable` is not enabled.

### Notify maintainers
@Baughn authored and @veprbl committed

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.64, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: hardware/video/nvidia.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139630
