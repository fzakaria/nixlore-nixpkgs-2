From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] dependencies of fetchurl are not in the binary cache, causing a lengthy rebuild of coreutils, curl etc
Date: Sun, 07 Mar 2021 19:54:05 +0000
Message-ID: <115299.c792341567@nixpkgs.nixlore.dev>
In-Reply-To: <115299@nixpkgs.nixlore.dev>
References: <115299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115299#issuecomment-792341567
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth FWIW it's not the normal `coreutils`, but rather this one, overridden just to bootstrap `fetchurl` (as far as I understand):

https://github.com/NixOS/nixpkgs/blob/1ac507ba981970c8e864624542e31eb1f4049751/pkgs/top-level/all-packages.nix#L371

Edit: update the link to point to a commit from nixos-20.09 instead of master.
