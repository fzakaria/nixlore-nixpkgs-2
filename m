From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request for Librewolf (Privacy-oriented Firefox)
Date: Wed, 06 Apr 2022 10:27:39 +0000
Message-ID: <167471.c1090108627@nixpkgs.nixlore.dev>
In-Reply-To: <167471@nixpkgs.nixlore.dev>
References: <167471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167471#issuecomment-1090108627
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@squalus is right. `librewolf` is already packaged and can be installed from `unstable` or `nixpkgs`.

For future reference, if you're [searching for a package using the package search](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=librewolf), please make sure to also check the unstable channel, as packages can be installed from there if they have been added after the last stable release (e.g. 22.05), as is the case for `librewolf`.

For more information on how to add channels take a look at the [official documentation](https://nixos.wiki/wiki/Nix_channels).

I'm going to close this issue but feel free to ping me if any problems arise when installing the package
