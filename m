From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to "make" wifi drivers
Date: Sun, 15 Nov 2020 01:56:00 +0000
Message-ID: <103792.c727294315@nixpkgs.nixlore.dev>
In-Reply-To: <103792@nixpkgs.nixlore.dev>
References: <103792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103792#issuecomment-727294315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nix way is to never run `make` by hand - nix will do that for you when you install a package. So the way to go is to write a package description. If the bash script does something important, that should be done in one of the shell hooks (probably preConfigurePhase). The manual and the code in this repo have a lot of examples of such packages.

It seems it will require a lot of brain power but I will try to learn the nix way. Docs on site are nice.
