From: "jeeger" <jeeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mediatomb: make service use group
Date: Fri, 18 Feb 2022 12:20:51 +0000
Message-ID: <160611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160611
X-GitHub-Login: jeeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service for mediatomb did not use the group configuration setting in the service configuration, I added in the group specification

###### Motivation for this change

Specifying the group the mediatomb binary will be run as.

###### Things done

Untested, since this is a very simple change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160611
base-commit: 997d3f8fcc3dcfaa92082e21a064aa596b55ee5c
