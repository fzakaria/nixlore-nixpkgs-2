From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-ng: A new approach to Emacs
Date: Wed, 05 Jul 2023 03:16:41 +0000
Message-ID: <199329.c1620956275@nixpkgs.nixlore.dev>
In-Reply-To: <199329@nixpkgs.nixlore.dev>
References: <199329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199329#issuecomment-1620956275
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it better to add it directly to nixpkgs instead of hundreds of flakes hustle?

It's better to have a flake per package, of course, since the source is pulled anyway. Less maintenance, more evaluation caching. If it wasn't better, they would not have implemented it!
