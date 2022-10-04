From: "aarmn" <aarmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weston is importing "libseat" rather than "seatd"
Date: Tue, 04 Oct 2022 22:21:31 +0000
Message-ID: <194503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194503
X-GitHub-Login: aarmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
error while building 
```
unpacking channels...
building Nix...
building the system configuration...
error: 'libseat' has been renamed to/replaced by 'seatd'
```

### Steps To Reproduce
using unstable channel trying to build a system using weston pkg 

### Expected behavior
building successfully 

### Additional context
I assume its an easy name swap changing "libseat" on 4th line to "seatd"

### Notify maintainers
@alyssais @vcunat @wkennington @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194503
