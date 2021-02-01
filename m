From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: remove myself as a maintainer
Date: Mon, 01 Feb 2021 19:36:04 +0000
Message-ID: <111567.rc568087463@nixpkgs.nixlore.dev>
In-Reply-To: <111567.rc567845449@nixpkgs.nixlore.dev>
References: <111567@nixpkgs.nixlore.dev> <111567.rc567845449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111567#discussion_r568087463
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -35,6 +35,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/explosion/cython-blis";
>      license = licenses.bsd3;
>      platforms = platforms.x86_64;
> -    maintainers = with maintainers; [ danieldk ];

But I don't really see how this communicates more clearly that there is no maintainer. If there is no `maintainers` attribute, then there is are no maintainers, right? And the absence of `meta.maintainers` is just as easy to query with Nix as whether `meta.maintainers` is an empty list.

> Also counting occurrences is not a valid argument when we talk about best practices because many of the old packages do not pass the contributing guide.

Or it is just the preferred way to indicate that a package does not have maintainers. Who knows?

Anyway, I will just merge this, because I currently have little time to maintain this set of packages. If someone wants to stick an empty maintainer list in them, power to them, maybe they can also take over maintainership :grinning: .
