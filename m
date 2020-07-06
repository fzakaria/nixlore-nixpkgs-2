From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gohufont package collision with spleen
Date: Mon, 06 Jul 2020 23:51:07 +0000
Message-ID: <92534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92534
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
package collision between gohufont and spleen

**To Reproduce**
Steps to reproduce the behavior:
1. install buildEnv
2. add gohufont and spleen
3. nix-update-profile

Alternatively, just install with nix-env (which is what buildEnv does).

**Expected behavior**
They should coexist.

**Screenshots**
![image](https://user-images.githubusercontent.com/56522/86668791-9a30d280-bfb8-11ea-965d-48a86127aadb.png)

**Additional context**
I have seen collisions with other bitmap fonts such as Tamzen.

**Notify maintainers**
@rnhmjoj @OmnipotentEntity 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.6-artix1-1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixpkgs-20.09pre232692.7db146538e4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92534
