From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: add a note about automatic maven upgrades
Date: Tue, 20 Jun 2023 15:13:17 +0000
Message-ID: <238774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238774
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is motivated by #238746

When upgrading maven, we had to update the hashes of the first invocation of the double invocation methods of packaging maven projects. This was caused by the implicit versions of maven plugins changing with the Maven upgrade. This is not an issue when the versions of all relevant plugins are explicitly set in the Maven project.

I added the section below to the docs so that hopefully this will be less of an issue in the future.
I will approach the upstream devs of existing packages and ask them to explicitly set the versions of the plugins.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238774
base-commit: e635ccdfeec84ffac2b62143198fb5383506c5e4
