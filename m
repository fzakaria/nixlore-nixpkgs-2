From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: investigate using jdupes/fdupes to reduce package sizes
Date: Thu, 25 Nov 2021 03:43:40 +0000
Message-ID: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openSUSE runs fdupes in many of their builds
https://github.com/bmwiedemann/openSUSE/blob/master/packages/f/fdupes/macros.fdupes
https://github.com/bmwiedemann/openSUSE/search?q=fdupes

but i think jdupes will be better than fdupes as it can create links automatically
```
 -l --link-soft         make relative symlinks for duplicates w/o prompting
 -L --link-hard         hard link all duplicate files without prompting
                        Windows allows a maximum of 1023 hard links per file
```
https://github.com/jbruchon/jdupes

this could be a hook

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147329
