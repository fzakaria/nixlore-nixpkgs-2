From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-emoji: promises inexistent black-and-white version
Date: Tue, 14 Mar 2023 15:20:06 +0000
Message-ID: <221181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221181
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The description of `noto-fonts-emoji` promises "Color and Black-and-White emoji fonts". However, only the "Noto Color Emoji" version is available after installation.

### Steps To Reproduce
1. Add `noto-fonts-emoji` to `fonts.fonts` in the NixOS configuration.
2. Search through available fonts using `font-manager`.

### Expected behavior
The black and white version is also available.

### Notes
I noticed on the [upstream repository](https://github.com/googlefonts/noto-emoji#monochrome-font) that the "The black-and-white emoji font is back under active development", so maybe this is the cause?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221181
