From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwallpaper: remove libseccomp dependency
Date: Wed, 09 Sep 2020 15:05:32 +0000
Message-ID: <97364.c689623702@nixpkgs.nixlore.dev>
In-Reply-To: <97364@nixpkgs.nixlore.dev>
References: <97364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97364#issuecomment-689623702
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones If you could also please open a backport PR to release-20.09 (I'm not sure if this is broken on 20.03 too?) it would be great https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes.

Sure, PR for 20.09: #97547

This currently isnt needed for 20.03, as this still has [a compatible version of libseccomp](https://github.com/NixOS/nixpkgs/blob/nixos-20.03/pkgs/development/libraries/libseccomp/default.nix#L5).
