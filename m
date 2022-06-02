From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installer: add kexec-tarball
Date: Thu, 02 Jun 2022 21:29:40 +0000
Message-ID: <176004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176004
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a tarball including kexec and all the required nix dependencies.
Enable to use kexec on system where kexec is not available and/or where you don't want to depend on existing kexec.

This code is a copy code from nix-community/nixos-generators and cleverca22/nix-tests 

cc @cleverca22 
cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176004
base-commit: 6435617524425184cbac33b65560953b589cc816
