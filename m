From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use makeScope for building Erlang packages
Date: Mon, 07 Dec 2020 17:13:17 +0000
Message-ID: <106260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106260
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `beam.packages.*` are defined as a set of regular derivations which makes it hard to add more packages (in my case Erlang LS and Elixir LS). It would be handy to have it handled via `makeScope` which should then add `overrideScope'` function to add more packages where needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106260
