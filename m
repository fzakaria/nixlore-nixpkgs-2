From: "francocalvo" <francocalvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamtinkerlaunch: it's not handling `nxm` links
Date: Fri, 12 May 2023 02:23:25 +0000
Message-ID: <231394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231394
X-GitHub-Login: francocalvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The MO2 install it's  not handling NXM links, making it impossible to install modes from Nexus.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install SteamTinkerLaunch.
2. Apply patch in config file from #210018
3. Execute `steamtinkerlaunch compat add`
4. Run a game (like Fallout New Vegas in my case) with STL as compat tool.
5. Click on MO2 in the menu, it'll install MO2 and execute it.
6. Link MO2 to Nexus account.
7. Go to any mod ([example](https://www.nexusmods.com/newvegas/mods/67883?tab=files&file_id=1000106485&nmm=1)), try to download it with MO2. You can choose it from the picker, as it seems to be linked to some MO2 instance?

### Expected behavior
The mod would appear in the Download tab and be able to configure it with it. Instead, nothing happens.


### Notify maintainers

@urandom2 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12-zen1, NixOS, 23.05 (Stoat), 23.05.20230502.1a411f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231394
