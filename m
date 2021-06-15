From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel modules vanished after updating to 21.05?
Date: Tue, 15 Jun 2021 16:06:28 +0000
Message-ID: <126967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126967
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It seems to me that the `fbcon`, the `crc32c` and maybe even other kernel modules vanished from the 5.4 kernel from 20.09 to 21.05?
The former is not (yet?) an issue for me, but the `crc32c` might become an issue in one of my machines (not sure yet).

Why did these vanish? Are they just being renamed? If so, why does this happen in a stable kernel? Is this a NixOS issue?

I have them in `initrd.availableKernelModules`.

**Notify maintainers**

@thoughtpolice as [maintainer of the 5.4 kernel](https://search.nixos.org/packages?channel=21.05&show=linuxPackages_5_4.kernel&from=0&size=50&sort=relevance&query=linuxPackages_5_4.kernel)

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.git.eb7e1ef185f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-19.09.2209.dca7ec628e5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126967
