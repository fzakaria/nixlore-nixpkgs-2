From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssm-agent: fix bad user declaration
Date: Sun, 04 Oct 2020 00:31:07 +0000
Message-ID: <99520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99520
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make `ssm-agent` service evaluate properly, and make Session Manager actually useful.

###### Things done

Built and run on an EC2 nixos image, and connected to the system through AWS Systems Manager > Session Manager.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99520
base-commit: 86e6adc799ef0dd9019002f623f733973b6e46dd
