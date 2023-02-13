From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beam/fetchMixDeps: disable --only flag when mixEnv is empty
Date: Mon, 13 Feb 2023 20:01:23 +0000
Message-ID: <216214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216214
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beam/fetchMixDeps: disable --only flag when mixEnv is empty

* mixEnv being empty will include all dependencies.

* Brief documenting because it's useful for loading tests dependencies.
  * I'm a bit unsure about how to document this... Still thinking.
  * (Actually, tests should be documented in Elixir.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216214
base-commit: ccd5c434cc2e4568b912b3d0773795f68821d26f
