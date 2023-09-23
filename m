From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptomator: Cannot mount vault as FUSE volume
Date: Sat, 23 Sep 2023 19:58:49 +0000
Message-ID: <256886.c1732398274@nixpkgs.nixlore.dev>
In-Reply-To: <256886@nixpkgs.nixlore.dev>
References: <256886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256886#issuecomment-1732398274
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be related to https://github.com/cryptomator/fuse-nio-adapter/issues/72

It seems since they switched to the new fuse integration they only search a predefined number of paths.

This is also consistent as the nix build of cryptomator works on non nixos linux.
