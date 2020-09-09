From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: network not working
Date: Wed, 09 Sep 2020 23:34:00 +0000
Message-ID: <97610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97610
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Install unityhub
2. Install unity2020 from there and create a new project
3. Try to use the package manager or any service that requires network, it fails with some dns errors

**Expected behavior**
Network works

**Screenshots**
![image](https://user-images.githubusercontent.com/7735145/92664903-87fb4980-f305-11ea-995f-291bb3e583c6.png)


**Additional context**
I'm using a custom DNS setup with stubby DNS that works as it should, unsure if the application is at fault or the userenv is not correctly propagating the DNS config

**Notify maintainers**
@tesq0 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.63, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre242769.61525137fd1, nixpkgs, solaros"`
 - channels(maciej): `"nixpkgs-20.09pre242495.3c0e3697520, solaros"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- unityhub
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97610
