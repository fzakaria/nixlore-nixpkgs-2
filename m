From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: add function escapeXML
Date: Sun, 03 Oct 2021 09:31:11 +0000
Message-ID: <140356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140356
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Given a string, this function returns a string that can be inserted verbatim in an XML document. This is handy when generating XML configurations and going through `builtins.toXML` and `xsltproc` is a bit too much. Could, e.g., be used in `toPlist`.

Edit: See https://github.com/NixOS/nixpkgs/issues/121571

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140356
base-commit: a7eb89bdba881d71c49b94ea3e12af9b8b10768d
