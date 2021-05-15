From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: Add anchors to dhall sections
Date: Sat, 15 May 2021 18:32:16 +0000
Message-ID: <123147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123147
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will ensure the sections have stable links as well as prevent conflicts (pandoc uses heading text for ids and DocBook requires unique ids across the book).

This was missed in #123051 review. cc @Gabriel439

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123147
base-commit: 059c4b584e1c90636a56ff8f7b5e771de30154d7
