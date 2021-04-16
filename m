From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: put the different ansible versions in the python-packages set.
Date: Fri, 16 Apr 2021 12:04:03 +0000
Message-ID: <119609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119609
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was trying to create an ansible environment with ansible 2.10 and I was expecting the different versions to be in python-packages.nix while the ansible different versions are created somewhere else 
```
  inherit (callPackage ../tools/admin/ansible { })
    ansible
    ansible_2_8
    ansible_2_9
    ansible_2_10;
```
by overriding the default python3Packages.ansible

It makes the creation of python environment harder with a non-default ansible harder and doesn't seem to be a good practice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119609
