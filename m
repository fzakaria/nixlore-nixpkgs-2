From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation clarification request: Explain why we need both self and super
Date: Wed, 24 May 2023 01:11:41 +0000
Message-ID: <233712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233712
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm learning nixos. I found [the description of overlays](https://github.com/NixOS/nixpkgs/blob/b0671cbf1e5c443f7fbfd4941ee0f8a151435114/nixos/modules/misc/nixpkgs.nix#L188) a bit unsatisfying, it seems natural for the reader to be curious as to why both `self` and `super` are necessary, my guess is that super will tend to contain everything that self does? but it isn't explained, and it's quite difficult to guess.

The OOP language "self" and "super" are confusing, given that we haven't been told what type the object is, what it inherits, nor even the name of whatever method this is supposed to be. I don't think a function can be understood as a method if we never handle the object they're supposedly part of, when they're just being passed around as a first class function.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233712
