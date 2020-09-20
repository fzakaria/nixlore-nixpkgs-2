From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 19:15:58 +0000
Message-ID: <98341.c695824598@nixpkgs.nixlore.dev>
In-Reply-To: <98341@nixpkgs.nixlore.dev>
References: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341#issuecomment-695824598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you mean that `wrapGAppsHook` is missing in this [file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/harfbuzz/default.nix)?

No, it would be the haskell package's executable that needs to be wrapped (as that is what I believe the issue here is)

> I am beginner, but I try to use NixOS to compile a Haskell package which apparently needs gobject-introspection data for harfbuzz.
