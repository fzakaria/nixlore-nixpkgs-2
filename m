From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: comixcursors: longDescription renders wrong
Date: Sat, 05 Mar 2022 03:17:29 +0000
Message-ID: <162844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162844
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [`comixcursors`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/icons/comixcursors/default.nix) package (which I added and maintain) has a `meta.longDescription` that is rendering wrong at <https://search.nixos.org>.  It seems that I used the wrong markup language.

I'd like to ask: what is the markup language that we're supposed to use in `meta.longDescription`s?

I've been unable to find an answer to this in the documentation, and unable to find a working example in some package's `.nix` file, even though IIRC I've come across some description in search results that correctly rendered some quoted code with extra styling.  When I first wrote my package's description, it was 4 months ago with NixOS 21.05, and I'd somehow thought that DocBook was the correct language to use.  Looking at other packages' descriptions, I see some other attempts to use markup (or Markdown), which is maybe what influenced me, but now I see that these are also rendering wrong.  My longer more-structured description looks especially bad, so it should be fixed.

### Steps to reproduce

<https://search.nixos.org/packages?channel=unstable&show=comixcursors&query=comixcursors>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162844
