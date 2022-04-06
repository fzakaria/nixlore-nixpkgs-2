From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.twisted fails to build on darwin
Date: Wed, 06 Apr 2022 15:15:51 +0000
Message-ID: <166912.c1090390895@nixpkgs.nixlore.dev>
In-Reply-To: <166912@nixpkgs.nixlore.dev>
References: <166912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166912#issuecomment-1090390895
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm on https://github.com/NixOS/nixpkgs/commit/941b4b8f048a383366e24c12022e99c87db09db6 and I can't reproduce this problem on x86_64-linux.

Same revision here! I don't see how this would be a platform-dependent issue though... The failure happens in the patch phase, which has zero [platform-dependent things in it that I can see](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/python-modules/twisted/default.nix#L20-L36).
