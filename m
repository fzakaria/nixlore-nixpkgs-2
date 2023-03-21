From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang: normalize version name
Date: Tue, 21 Mar 2023 18:08:28 +0000
Message-ID: <222402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222402
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

erlang: normalize version name

* Turns `erlangR25` into an alias of `erlang_25`.
  - Only change is `R` -> `_`, but everywhere.
    - Does not change any other suffix.
  - Applies same logic to all variations.
  - See code for more details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222402
base-commit: 9745d185b08ff323c9535e2f6429a87ff65f20a5
