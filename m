From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: specify that `longDescription` should be Markdown
Date: Mon, 29 Aug 2022 12:17:44 +0000
Message-ID: <188805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188805
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixos-search/issues/525 for context.

In the spirit of [RFC 72](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md), document that `longDescription` is in Markdown format (should this be CommonMark?).

This is purely a documentation change because I don't think there are currently any consumers of `longDescription` that rely on it being a particular format besides plain text.

Producers, on the other hand, [seem](https://github.com/NixOS/nixpkgs/pull/45534/files) [to](https://github.com/NixOS/nixpkgs/pull/164508/files) have been using the Markdown convention, if any.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188805
base-commit: d251980504f95bec2d7c807b5536363cc91e9d25
