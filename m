From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon desktop: cannot install or update user-installed applets, desklets, extensions, ...
Date: Mon, 18 Apr 2022 08:31:45 +0000
Message-ID: <168924.c1101217472@nixpkgs.nixlore.dev>
In-Reply-To: <168924@nixpkgs.nixlore.dev>
References: <168924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168924#issuecomment-1101217472
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing [`gettext`][gettext] that provided `msgfmt` solved the issue. Shouldn't `gettext` be a dependency of Cinnamon desktop then?

[gettext]: https://search.nixos.org/packages?channel=21.11&show=gettext&type=packages&query=gettext
