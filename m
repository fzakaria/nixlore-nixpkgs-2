From: "victorb" <victorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Change initialHashedPassword to initialPassword
Date: Fri, 27 Nov 2020 13:36:26 +0000
Message-ID: <105143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105143
X-GitHub-Login: victorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixing incorrect documentation. As the value is clear text, not hashed, it should use initialPassword instead, otherwise login won't work with the provided password.

###### Things done

- [X] Tested locally on nixos via `nixos-rebuild build-vm` on release 20.09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105143
base-commit: 43ca7fb8ec1b92cd5cb20d7532f9d6b289d7e7e0
