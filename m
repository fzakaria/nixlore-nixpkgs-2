From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty's diff kitten does not perform syntax-highlighting
Date: Mon, 31 Jan 2022 01:08:22 +0000
Message-ID: <157469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157469
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kitty +kitten diff a.py b.py` outputs a split diff, but the contents aren't syntax-highlighted. The kitty documentation says `pygments` is required for syntax-highlighting to work, though simply adding `python3Packages.pygments` to the Nix recipe does not seem to be enough to produce the desired highlighting.


### Notify maintainers
@Luflosi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157469
