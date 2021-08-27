From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lens: Always break .config/Lens permissions on exit
Date: Fri, 27 Aug 2021 02:37:54 +0000
Message-ID: <135852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135852
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very annoying and I couldn't figure if this is a NixOS specific issue or an application bug.

Every time I close the app, the next time I open it I see the permission error. Attached is the screenshot.

### Screenshots
![image](https://user-images.githubusercontent.com/25278/131062515-7aa61418-6838-4703-8f3a-b715f3180f6f.png)

### Notify maintainers
@dbirks 
@oxzi 

### Metadata
```console
[user@system:~]$` nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(otavio): `"nixpkgs-21.11pre303435.077b2825cd3"`
 - channels(root): `"nixos-21.11pre311000.5bc8b980b91, home-manager, nixpkgs-unstable-21.11pre303315.16105403bdd"`
 - nixpkgs: `/home/otavio/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135852
