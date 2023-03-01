From: "nickrttn" <nickrttn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a `darwin` target for `newt`
Date: Wed, 01 Mar 2023 08:06:36 +0000
Message-ID: <218954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218954
X-GitHub-Login: nickrttn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`newt`: Newt is a programming library for color text mode, widget based user
interfaces.  Newt can be used to add stacked windows, entry widgets,
checkboxes, radio buttons, labels, plain text fields, scrollbars,
etc., to text mode user interfaces.  Newt is based on the slang library.

_`newt` is [present](https://search.nixos.org/packages?channel=unstable&show=newt&from=0&size=50&sort=relevance&type=packages&query=newt) in nixpkgs but only built for `linux` targets. It would be great if it could also be built for `darwin` Homebrew has a [`newt` formula](https://github.com/Homebrew/homebrew-core/blob/6784cc31d6761b95a1b405f10580d17a4e5e6ce2/Formula/newt.rb#L1), but since I just started using Nix I wasn't able yet to port it to a Nix file. My best try can be [found here](https://github.com/NixOS/nixpkgs/compare/master...nickrttn:nixpkgs:lib/newt)._

**Metadata**

* homepage URL: https://pagure.io/newt
* source URL: https://pagure.io/newt/tree/master
* license: gpl2+
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218954
