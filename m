From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnetCorePackages.combinePackages: fails with dotnet-sdk_6
Date: Fri, 07 Oct 2022 06:15:39 +0000
Message-ID: <194867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194867
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As of #194061 combinePackages fails when sdk_6_0 is added to the package list.  

The LICENSE.txt and ThirdPartyNotices.txt files are no longer in the root of the package as that derivation expects which breaks the build if sdk_6_0 is included.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add ```(with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_3_1 ])``` to your packages or inputs.
2. Build

### Notify maintainers
Not sure who to notify
@mdarocha made the commit and is the last commit to be made

### Metadata
- system: `"x86_64-linux"`
 - host os: `Linux 5.19.12, NixOS, 22.11 (Raccoon), 22.11pre413974.59d2991d425`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(zyl): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194867
