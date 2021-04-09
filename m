From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 09 Apr 2021 11:42:56 +0000
Message-ID: <113244.r632250937@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#pullrequestreview-632250937
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a few nitpicking comments.

~~I think that the "core" (named srht in `default.nix`) module is not accessible from a user point of view, right? However, it contains some utilities (like `srht-keygen`) that may be useful to the user, so it may be a good idea to expose it to the user.~~ (edit: this is related to the package, not the module, and the module does put `srht-keygen` and other binaries in the environment)
