From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sssd + AD/LDAP stopped working after update to 21.11 or unstable due to misconfigured SASL
Date: Wed, 02 Feb 2022 05:25:33 +0000
Message-ID: <157803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157803
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
sssd + AD/LDAP stopped working after update to 21.11 or unstable due to misconfigured SASL

### Steps To Reproduce
1. Update from 21.05 to 21.11
2. Attempt to log in

### Expected behavior
Log in works

### Additional context
Errors in logs are:
```
No worthy mechs found
SASL: No worthy mechs found
ldap_sasl_interactive_bind_s failed (-6)[Unknown authentication method]
Unsable to establish connection [number]: Authentication failed
```

### Notify maintainers
@e-user @illustris 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: "x86_64-linux"
- host os: "Linux 5.10.88, NixOS, 21.05.4719.0fd9ee1aa36 (Okapi)'
- multi-user?: `yes`
- sandbox: `yes`
- version `nix-env (Nix) 2.3.16`
- channels(root): `"nixos-21.05.4719.0fd9ee1aa36"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157803
