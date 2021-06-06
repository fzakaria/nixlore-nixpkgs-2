From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [pkgs.wpsoffice] crash with no logs, but works on steam-run
Date: Sun, 06 Jun 2021 12:48:03 +0000
Message-ID: <125951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125951
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When open any component of wps office,
it shows an dialog "An error has occurred in WPS" and crash.
No logs found, but it works by using steam-run.

**To Reproduce**
Steps to reproduce the behavior:
1. Install package pkgs.wpsoffice
2. Open it in terminal or click office logo
3. It shows an error dialog, self-restart repeatedly and exit.

**Screenshots**
![Screenshot from 2021-06-06 20-45-02](https://user-images.githubusercontent.com/25173827/120924839-3d79f280-c708-11eb-9abc-f697c957a2e5.png)

**Notify maintainers**
@Ninlives @Th0rgal 

**Metadata**
`````
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16-zen1, NixOS, 21.05.742.0edbcd01f6a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05"`
 - channels(vanilla): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/vanilla/.nix-defexpr/channels/nixpkgs`
`````

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125951
