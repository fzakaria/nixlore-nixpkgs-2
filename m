From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add documentation for moved secrets in stage 1
Date: Fri, 04 Nov 2022 12:00:40 +0000
Message-ID: <199515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199515
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add documentation for moved secrets in stage 1

###### Description of changes

I ran into the issue that I could not switch to a new generation because nixos-rebuild tried to regenerate initrd that referenced moved secrets, I thought it would be good to document this behaviour because it's unintuitive at first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199515
base-commit: 3b21dadc8e4d4e6629581caf345721d5ea988e16
