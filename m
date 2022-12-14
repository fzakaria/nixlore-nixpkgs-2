From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: detect duplicate modules
Date: Wed, 14 Dec 2022 11:44:57 +0000
Message-ID: <206061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx breaks at runtime when duplicate modules are added. To detect this, add a `name` key to all modules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206061
base-commit: 60797a3bfe8b65b85a53cc29bff1d81e2c6056d9
