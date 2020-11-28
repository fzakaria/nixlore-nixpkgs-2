From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] doc/gnome: Port to Markdown
Date: Sat, 28 Nov 2020 20:14:50 +0000
Message-ID: <105284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105284
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #104965

* Changed `variablelist` entries to separate sections
* Added anchors to list items inline using the [span syntax](https://pandoc.org/MANUAL.html#extension-bracketed_spans).
* ~~Admonitions do not seem to work using the [fenced div syntax](https://pandoc.org/MANUAL.html#extension-fenced_divs) (even though pandoc uses them in docbook→markdown conversion), will use docbook for now.~~ Fixed in pandoc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105284
base-commit: f0c414d510a6de41e02979c76bf2fa631df7be34
