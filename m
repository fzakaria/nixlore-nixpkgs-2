From: "AlexD97" <AlexD97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision of dotnet-sdk and dotnet-runtime
Date: Thu, 03 Nov 2022 22:01:58 +0000
Message-ID: <199413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199413
X-GitHub-Login: AlexD97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I want to install dotnet-sdk and dotnet-runtime I get 
```
error: collision between `/nix/store/jx0yf1lmwy7inmxh5nncz40bpfl2shda-dotnet-runtime-6.0.10/shared/Microsoft.NETCore.App/6.0.10/libmscordbi.so' and `/nix/store/xzcrqns22fn9sb92dmnqyl1rjg5qgf9d-dotnet-sdk-6.0.402/shared/Microsoft.NETCore.App/6.0.10/libmscordbi.so'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install dotnet-sdk and dotnet-runtime

### Notify maintainers
@kuznero @mdarocha 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199413
