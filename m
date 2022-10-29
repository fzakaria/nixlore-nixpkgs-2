From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow to specify order of pam modules
Date: Sat, 29 Oct 2022 02:39:21 +0000
Message-ID: <198379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198379
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nixos/modules/security/pam.nix doesn't support specifying order of pam modules.

### Steps To Reproduce

N/A

### Expected behavior

We can specify a partial order to pam modules and toposort them.

### Screenshots

N/A

### Additional context

Sometimes I need to specify the order of pam modules. For example, I want u2f to have higher priority than sshAgentAuth. Otherwise I'll be locked out when unlocking screen with yubikey since sshAgentAuth needs me to input pin. Now I have to patch nixos/modules/security/pam.nix to adjust the order.

### Notify maintainers

@stigtsp @Lassulus 

### Metadata

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198379
