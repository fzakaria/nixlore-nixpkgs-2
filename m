From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.fast-tags is marked broken but builds successfully
Date: Fri, 13 May 2022 09:57:41 +0000
Message-ID: <172843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172843
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

haskellPackage.fast-tags is marked broken, but builds fine.

### Steps To Reproduce

```
nix-build . -A haskellPackages.fast-tags
```

The build fails because the package is marked broken.. it just needs to be marked as unbroken, but I don't know where to modify to achieve that as the brokeness is described in the generated `hackage-packages.nix` file. 

### Expected behavior
The build succeeds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172843
