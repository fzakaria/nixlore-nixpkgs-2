From: "soulomoon" <soulomoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support long name on networking.interfaces
Date: Wed, 22 Dec 2021 11:42:52 +0000
Message-ID: <151744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151744
X-GitHub-Login: soulomoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Support longer name on networking.interfaces
### Steps To Reproduce
set 
`networking.interfaces.enp0s20f0u1u1Link.wakeOnLan.enable= true;`
in configuration.nix in nixos

### Expected behavior
should work with long names

### Screenshots
```
       Failed assertions:
       - The name of networking.interfaces."enp0s20f0u1u1Link" is too long, it needs to be less than 16 characters.
```

### Additional context
Add any other context about the problem here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151744
