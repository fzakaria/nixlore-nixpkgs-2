From: "vic" <vic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 03 Jul 2021 19:21:13 +0000
Message-ID: <95903.c873457965@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-873457965
X-GitHub-Login: vic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🎉 Same here! finally set `system = aarch64-darwin` and `extra-platforms = x86_64-darwin aarch64-darwin` as pointed by others on my nix.conf, re-installed nixFlakes (i'm using it plus nix-darwin and home-manager on my setup) and most packages work, just did a tiny overlay for few things complaining: haskell packages (till #126195 gets merged). Thanks so much to all people involved on this :)

https://user-images.githubusercontent.com/331/124364843-ad956e80-dc09-11eb-948d-c94440352226.png

edit: extracted my [`mkDarwinSystem`](https://github.com/vic/mk-darwin-system/blob/main/default.nix) function as a flake from my [nix configuration](http://github.com/vic/vix) if hopes it can help anyone.
