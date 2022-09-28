From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: provide sshd hardening profile/settings
Date: Wed, 28 Sep 2022 21:57:31 +0000
Message-ID: <193407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193407
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I migrated a server from ansible to nixos recently. One thing I lost in the transition is the sshd hardening setup by this collection https://github.com/dev-sec/ansible-ssh-hardening .

I wonder if we could generate a profile or option to enable similar settings in nixpkgs ? would that be accepted ? 

pinging @das_j as openssh maintainer . 


NB: While I dont really care for module maintainers in general, it would be nice to have some for the sshd  nixos/modules/services/networking/ssh/sshd.nix module considering how critical that is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193407
