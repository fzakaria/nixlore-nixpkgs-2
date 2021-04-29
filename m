From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Thu, 29 Apr 2021 15:22:54 +0000
Message-ID: <120638.c829331803@nixpkgs.nixlore.dev>
In-Reply-To: <120638@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#issuecomment-829331803
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when based on pypi
`nix-shell maintainers/scripts/update.nix --argstr package python3.pkgs.btrfs`
should be able to update the package

(i just confirmed that's the case for the package before my github source change)
(`nix-update python3.pkgs.btrfs` works in either case though)

i'd like to hear if there's other advantages though
