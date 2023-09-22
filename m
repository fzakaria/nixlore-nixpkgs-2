From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sudo` module broken
Date: Fri, 22 Sep 2023 15:20:42 +0000
Message-ID: <256713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256713
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

       error: attribute 'sudo' missing

       at /nix/store/p0vbrwdawc1n0mvk2lls06scl61lvzjq-source/nixos/modules/security/sudo.nix:13:31:

           12|     with config.security;
           13|     pam.enableSSHAgentAuth && pam.sudo.sshAgentAuth;
             |                               ^
           14|

### Steps To Reproduce

Build a system that includes `pam.enableSSHAgentAuth

### Expected behavior

That it should beuild

### Additional context

This appears to be a consequence of 8742134c80539b3f8e9c7c51b13a225a92e97b9a

### Notify maintainers

@nbraud this appears to be your change?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256713
