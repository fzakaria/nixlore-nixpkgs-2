From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check if `libpng = libpng12` overrides in all-packages.nix are still necessary
Date: Fri, 03 Nov 2023 23:56:03 +0000
Message-ID: <259879.c1793252044@nixpkgs.nixlore.dev>
In-Reply-To: <259879@nixpkgs.nixlore.dev>
References: <259879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259879#issuecomment-1793252044
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If the override is still necessary then move it directly to the default.nix with a comment about why.
> 
> may I ask why ? I though preferred way is to override in all-packages. This is also preferred way in pkgs/by-name [`master`/pkgs/by-name#changing-implicit-attribute-defaults](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name?rgh-link-date=2023-11-03T21%3A14%3A40Z#changing-implicit-attribute-defaults)

Because `callPackage` overrides are kinda hidden and can result in confusion, the reason I created this issue was because a person on matrix was confused why one package used libpng12
