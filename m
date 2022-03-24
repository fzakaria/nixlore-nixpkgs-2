From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa: Device select Vulkan layer appears to be missing
Date: Thu, 24 Mar 2022 13:33:51 +0000
Message-ID: <165616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165616
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Someone analysed my steam system info when I was asking for help with issues with Elden Ring in https://github.com/ValveSoftware/Proton/issues/5613#issuecomment-1076358061. I don't know much about what this means, but I thought I'd raise it as it seems important:

> Hello, looking at your current system information, Mesa's device select vulkan layer appears to be missing. While DXVK and VKD3D-Proton may deal with that, you may unexpectedly end up using lavapipe (Mesa's CPU based Vulkan render pipeline) instead of your GPU. This is something to ask your distro's package maintainer for Mesa about.

### Notify maintainers
@primeos 
@vcunat 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.15, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211001_4f49615`
 - channels(root): `"home-manager, nixos-21.11pre321644.5e2018f7b38"`
 - channels(ashe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

### Steam System Info
Gist can be found [here](https://gist.github.com/Ashe/2f5335744a3f1ede192524d4fd3f100b) (it's too big to directly paste here).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165616
