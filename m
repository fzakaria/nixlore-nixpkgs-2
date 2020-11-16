From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: wezterm
Date: Mon, 16 Nov 2020 09:05:35 +0000
Message-ID: <90696.c727841060@nixpkgs.nixlore.dev>
In-Reply-To: <90696@nixpkgs.nixlore.dev>
References: <90696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90696#issuecomment-727841060
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some discussion on wezterm's gitter: https://gitter.im/wezterm/Lobby?at=5fada3f5b4283c208a5f7d5c

Here is a recap':
I tried to build it as well a few days ago:
The standard `buildRustPackage` helper does something wonky with the packages and I get a version error with some dependencies.
Building the latest stable release manually with cargo doesn't work either for a different reason. The rust version of nixos 20.09 is too old (v1.45 vs v1.47), the build has been fixed in master for rust 1.45.
I tried to update to rust 1.47, but I got the same error. I think I did something wrong (still relatively new to Nix).
 
I tried to compile the latest master with rust 1.45, it works, but then when I run it I get an error saying it can't find `libEGL.so`.
And I stopped searching for now. If anyone wants to continue, feel free!
