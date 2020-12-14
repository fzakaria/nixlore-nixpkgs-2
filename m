From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.imagick: upgrade to ImageMagick 7
Date: Mon, 14 Dec 2020 14:25:20 +0000
Message-ID: <106905.c744474780@nixpkgs.nixlore.dev>
In-Reply-To: <106905@nixpkgs.nixlore.dev>
References: <106905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106905#issuecomment-744474780
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for your contribution! :)

The imagick extension for PHP is an extension and not a package, so the commit message should be `phpExtensions.imagick: message` because that's actual attribute name of the derivation.

I would say that I'm in favor of this change, we won't backport it to stable of course, so it ends up in the next stable. I mean ImageMagick 6 is older than 7. Sooner or later we would have to move forward.

@ofborg build phpExtensions.imagick
