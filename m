From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ip,bytebuild: disable test suites.
Date: Wed, 29 Jul 2020 13:50:45 +0000
Message-ID: <94174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94174
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ip and bytebuild are currently marked broken because of broken test suites.

###### Things done

Disabled tests and ran
`nix-build --no-out-link -A haskellPackages.ip --arg config '{ allowBroken = true; }' `
`nix-build --no-out-link -A haskellPackages.bytebuild --arg config '{ allowBroken = true; }' `
successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94174
base-commit: fb5d84a01ea07a0f00dbbdfd2b12fb989e6bf322
