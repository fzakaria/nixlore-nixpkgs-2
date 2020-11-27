From: "wayofthepie" <wayofthepie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: convert coq to commonmark
Date: Fri, 27 Nov 2020 08:15:55 +0000
Message-ID: <105120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105120
X-GitHub-Login: wayofthepie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converts the coq section in the docs to commonmark, closes #104964. 

I just figured out `pandoc` has a `--wrap none` argument also, which prevents hard-wraps on conversion:

```bash
$ pandoc \
    --from docbook \
    --to commonmark \
    --wrap none \
    languages-frameworks/coq.xml > languages-frameworks/coq.section.md
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105120
base-commit: c6a8fcd945ae64c5875432dc7e8a6ff112a9c209
