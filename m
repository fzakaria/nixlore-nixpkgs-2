From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea module creates system user and group without reproducible UID/GID
Date: Sun, 07 Nov 2021 21:21:16 +0000
Message-ID: <145014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145014
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gitea module creates system user and group without reproducible UID/GID.

### Expected behavior
Every user and group should be created with a statically defined UID/GID.

### Additional context
Unfortunately, defining a value now would result in a breaking change. What would be the best way to handle this?

### Notify maintainers

@srhb @ma27 @disassembler @bjornfor

### Metadata

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.gitea
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145014
