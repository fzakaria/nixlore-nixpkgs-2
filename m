From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssm-agent: correctly declare user
Date: Tue, 29 Sep 2020 00:54:05 +0000
Message-ID: <99053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99053
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is no nixos option `systemd.services.ssm-agent.users`.

###### Things done

Built an AMI on EC2, loaded it, and connected to it through Session Manager.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99053
base-commit: 09eb860c995d4b8d875c6322fe573cc01918e357
