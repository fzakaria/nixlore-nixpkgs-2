From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: omnisharp-roslyn fails to build
Date: Wed, 26 Oct 2022 11:45:36 +0000
Message-ID: <197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197894
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
 `nix-shell -p omnisharp-roslyn`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kw2m5rpnaxkdj3nd632sf38yc1bqgkrg-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/src/OmniSharp.Roslyn/OmniSharp.Roslyn.csproj : error NU1504: Duplicate 'PackageReference' items found. Remove the duplicate items or use the Update functionality to ensure a consistent restore behavior. The duplicate 'PackageReference' items are: Microsoft.CodeAnalysis.Common 4.2.0-3.22169.1, Microsoft.CodeAnalysis.Common 4.2.0-3.22169.1.
```

### Additional context
Could be related to https://github.com/NixOS/nixpkgs/pull/193033

### Notify maintainers
@tesq0 @ericdallo @corngood @mdarocha

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11.20221025.f994293`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197894
