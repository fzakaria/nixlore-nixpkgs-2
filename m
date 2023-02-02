From: "TheBenCollins" <TheBenCollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix mistake in command execution parameter
Date: Thu, 02 Feb 2023 15:44:32 +0000
Message-ID: <214199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214199
X-GitHub-Login: TheBenCollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invoking cadvisor sent the command line parameter `-storage_driver_user` twice, once passing `cfg.storageDriverHost`. Fix the typo and pass the host config option to the command line parameter `-storage_driver_host`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214199
base-commit: 670f5fd185298a7817cbe36a6dc885de26016954
