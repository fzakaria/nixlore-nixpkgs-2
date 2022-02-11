From: "cixel" <cixel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update 1.17.nix (update Go version to latest 1.17.7)
Date: Fri, 11 Feb 2022 20:45:30 +0000
Message-ID: <159296.c1036607309@nixpkgs.nixlore.dev>
In-Reply-To: <159296@nixpkgs.nixlore.dev>
References: <159296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159296#issuecomment-1036607309
X-GitHub-Login: cixel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense to update [the 1.16 track](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/go/1.16.nix#L57) to to 1.16.14 as well, since it includes the [same security fixes](https://groups.google.com/g/golang-announce/c/SUsQn0aSgPQ/m/gx45t8JEAgAJ). 

Perhaps that should be a separate PR? I'm not sure what the convention is for things like this.
