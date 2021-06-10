From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.printing failure blocking nixos-unstable
Date: Thu, 10 Jun 2021 06:37:18 +0000
Message-ID: <126449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126449
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Hydra encountered a problem [here](https://hydra.nixos.org/build/145123871#tabs-summary) blocking the channel.

I've attached the log, because hydra will replace it by a succesful log if the test turns out to be unreliable instead of broken.
[m0xnk96mr6yly0ybva44m9rx4pcgaaln-vm-test-run-printing.drv.txt](https://github.com/NixOS/nixpkgs/files/6628936/m0xnk96mr6yly0ybva44m9rx4pcgaaln-vm-test-run-printing.drv.txt)

**Notify maintainers**

@matthewbauer (cups)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - cups
 - nixosTests.printing
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126449
