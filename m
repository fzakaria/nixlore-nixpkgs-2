From: "phrogg" <phrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc465cn[lpr,cupswrapper]: init at 1.0.1-1
Date: Wed, 30 Nov 2022 11:32:45 +0000
Message-ID: <200773.c1332012450@nixpkgs.nixlore.dev>
In-Reply-To: <200773@nixpkgs.nixlore.dev>
References: <200773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200773#issuecomment-1332012450
X-GitHub-Login: phrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commits adding the files to `pkgs/top-level/all-packages.nix` will have to be squashed into the commits for adding the files. In the end, there should be one commit for each package, with each commit adding the new file for the package and adding the line in `all-packages.nix`.

Ahh thanks.

> Hey, welcome to nixpkgs!
>
> We need references to those two packages in `pkgs/top-level/all-packages.nix`, then others can `nix-build -A <attribute>` to build them.
>
> We also require individual commits per attribute you are touching, so that would be one for adding yourself as a maintainer, then one for each package.
>
> Thanks!

Then I did not understand this correctly, I thought I need a commit for each file that has changed.

Nevertheless it should be correct now.
