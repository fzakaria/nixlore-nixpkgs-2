From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Thu, 27 Aug 2020 09:25:25 +0000
Message-ID: <96414.c681833605@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-681833605
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Thanks, that solution works. I was looking for a way to redefine it here
https://github.com/NixOS/nixpkgs/blob/9c94af3506ab86e01dc4fdd00bc2bf9d900652f9/pkgs/top-level/all-packages.nix#L5697-L5699
as it's not guaranteed that all major releases in nix would be on the same version of go. But that can be left for when 0.13 is out.

I'll change `generic.nix` to just use 1.14 for now, and add an appropriate comment in the file in a bit.
