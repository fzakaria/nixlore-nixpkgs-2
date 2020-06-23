From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix does not fetch packages from the binary cache
Date: Tue, 23 Jun 2020 08:20:47 +0000
Message-ID: <91338.c647988839@nixpkgs.nixlore.dev>
In-Reply-To: <91338@nixpkgs.nixlore.dev>
References: <91338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91338#issuecomment-647988839
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have some "overrides"?  With commit 9480bae3 and x86_64-linux, I'm getting
```
$ nix-instantiate -A kdenlive
/nix/store/vjkqg5083j48zslzii5igwmvv1iarwwr-kdenlive-19.12.3.drv
```
(different derivation path than you) and that one is fully in cache.  Same story with `qt5qtwebkit`.

_A dependency of `freecad` won't build at that commit, but that apparently isn't the core of_ your _problem._
