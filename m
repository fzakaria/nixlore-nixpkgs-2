From: "wayofthepie" <wayofthepie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 10:02:09 +0000
Message-ID: <105007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007
X-GitHub-Login: wayofthepie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change implements the conversion mentioned in #104962. It is pretty much a straight `pandoc` conversion. There are two differences from the old version.

The link text in `15.3.6.1.1. Building in a Shell (for Mix Projects)` which links back to `15.3.6.1. Creating a Shell` does not contain the section number anymore:

**Before this change**
![image](https://user-images.githubusercontent.com/1102174/100336068-9f290980-2fcd-11eb-965e-8cc04bde1691.png)
**After this change**
![image](https://user-images.githubusercontent.com/1102174/100336097-a94b0800-2fcd-11eb-8af2-0cf4a9bf587d.png)

The other difference is the link to the main title of this section, the reference used to be `#sec-beam` now it is `#beam-languages-erlang-elixir-lfe` (edit: this is no longer an issue). Not 100% sure if either of those are major issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105007
base-commit: 850a73b2362f6b7041e907d5d29993c845aa2f72
