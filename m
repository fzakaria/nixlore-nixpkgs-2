From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools-port 949.0.1 broke various builds on macOS
Date: Sun, 25 Oct 2020 00:20:25 +0000
Message-ID: <101330.c716072844@nixpkgs.nixlore.dev>
In-Reply-To: <101330@nixpkgs.nixlore.dev>
References: <101330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101330#issuecomment-716072844
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/93596#issuecomment-695186910 means that this is the problem ~~now that~~ as clang is also adding the args:

https://github.com/NixOS/nixpkgs/blob/61d82f08f7338471fcc6e48bb9145d9e4f3bb44d/pkgs/build-support/bintools-wrapper/default.nix#L255
