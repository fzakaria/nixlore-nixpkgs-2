From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/update-users-groups: add support for account expiry
Date: Wed, 02 Aug 2023 11:57:01 +0000
Message-ID: <246772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246772
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Complete  #203792 by adding a NixOS test and fixing the perl script so that it also works for newly created users.

Original PR description:
Add users.users.<name>.expires. This allows giving temporary access to a user to a machine, and not have
to remember to remove it afterwards.

Ping: @zimbatm @RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246772
base-commit: 2b9b52d193bbf7c886dc7198cc0a9bc6dc0a10fd
