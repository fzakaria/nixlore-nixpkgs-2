From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.autoUpgrade: run when shutting down
Date: Wed, 04 Nov 2020 10:26:22 +0000
Message-ID: <102745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Offer a possibility to autoUpgrade a system upon shutdown.

**Additional context**
For anything but servers often a very convenient time to perform updates is when the user is not using the system. One indicator, though not always reliable, is the time a user chooses to shut down their system.

It should be possible to configure both a time (using `dates`) as well as the shutdown job, in case one does not often shut down. E.g., think about hibernating laptops.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: `system.autoUpgrade`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102745
