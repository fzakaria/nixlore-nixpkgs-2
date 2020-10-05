From: "cschmatzler" <cschmatzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awsebcli Missing service ID
Date: Mon, 05 Oct 2020 13:42:40 +0000
Message-ID: <99627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99627
X-GitHub-Login: cschmatzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Initiating a project fails with `ERROR: MissingServiceIdError - The model being used for the service elasticbeanstalk is missing the serviceId metadata property, which is required.`

**To Reproduce**
Steps to reproduce the behavior:
1. Install awsebcli on stable channel declaratively
2. Run `eb init`

**Expected behavior**
CLI intiates project

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**
@eqyiel

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 20.03.2964.252bfe01075 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2964.252bfe01075"`
 - channels(christoph): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99627
