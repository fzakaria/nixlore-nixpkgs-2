From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: omnisharp-roslyn: Can't find dotnet runtime
Date: Mon, 14 Aug 2023 08:59:44 +0000
Message-ID: <249075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249075
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running OmniSharp, the program is unable to find a dotnet runtime to use at all.  

When I remove the `command -v` part from the `command -v dotnet &>/dev/null` part of the script, it starts to work. Presumably because moving the command to /dev/null just isn't helping at all?

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/32674125/ed3967b5-6ee7-47ae-b8bf-22a5287db1ef)

![image](https://github.com/NixOS/nixpkgs/assets/32674125/2715e893-711d-4c43-a522-06aa22177295)

### Notify maintainers
@mdarocha 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7, NixOS, 23.11 (Tapir), 23.11.20230802.66aedfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(zyl): `""`
 - nixpkgs: `/etc/channels/nixpkgs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249075
