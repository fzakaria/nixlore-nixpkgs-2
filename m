From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 27 Oct 2022 09:12:53 +0000
Message-ID: <196133.c1293226903@nixpkgs.nixlore.dev>
In-Reply-To: <196133@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#issuecomment-1293226903
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinmoon, great! If you have macos:
- x86_64: Checkout this branch and add to the `pkgs/development/compilers/flutter/default.nix` missing dart and flutter soruces for `x86_64-darwin`. Then try to build some simple hello word project using this flutter.
- aarch64: You do not need any changes on this branch, just try to run hello world project using flutter built from this branch.
