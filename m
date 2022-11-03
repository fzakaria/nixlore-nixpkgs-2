From: "aarmn" <aarmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cppcheck: repo hash mismatch
Date: Thu, 03 Nov 2022 08:57:22 +0000
Message-ID: <199313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199313
X-GitHub-Login: aarmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. try installing cppcheck pkg

### Build log
```
building '/nix/store/lip9vi88nd3fvi8z5cq9nn1y9dvwkk17-source.drv'...

trying https://github.com/danmar/cppcheck/archive/2.9.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5340k  100 5340k    0     0  2363k      0  0:00:02  0:00:02 --:--:-- 3596k
unpacking source archive /build/2.9.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/lip9vi88nd3fvi8z5cq9nn1y9dvwkk17-source.drv':
         specified: sha256-8vwuNK7qQg+pkUnWpEe8272BuHJUaidm8MoGsXVt1X8=
            got:    sha256-bKZOAGInks26NmzlKo1T8NREO9xoF8ZsssNDzyTJwlU=
```

### Additional context
first visited while building distrobox

### Notify maintainers
@joachifm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.11 (Raccoon), 22.11pre421761.448a599c499`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199313
