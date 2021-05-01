From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dynamically-sized EC2 image exceeds output size limit on Hydra
Date: Sat, 01 May 2021 02:26:15 +0000
Message-ID: <121354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121354
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
For aarch64 (only, it seems), the amazonImage exceeds the output size limit on Hydra: https://hydra.nixos.org/build/142425973

This is channel-blocking.

**Notify maintainers**
@samueldr 
@grahamc 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121354
