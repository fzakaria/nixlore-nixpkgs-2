From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: remove myself as a maintainer
Date: Tue, 02 Feb 2021 13:05:46 +0000
Message-ID: <111567.rc568585640@nixpkgs.nixlore.dev>
In-Reply-To: <111567.rc567845449@nixpkgs.nixlore.dev>
References: <111567@nixpkgs.nixlore.dev> <111567.rc567845449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111567#discussion_r568585640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -35,6 +35,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/explosion/cython-blis";
>      license = licenses.bsd3;
>      platforms = platforms.x86_64;
> -    maintainers = with maintainers; [ danieldk ];

> If there is no maintainers attribute, then there is are no maintainers, right?

Then you say it passively but when you actively write that it is empty it is way more clear that there is no maintainer.

> And the absence of meta.maintainers is just as easy to query with Nix as whether meta.maintainers is an empty list.

My text editor can't query for missing maintainers while I fix something. 

> Anyway, I will just merge this, because I currently have little time to maintain this set of packages. If someone wants to stick an empty maintainer list in them, power to them, maybe they can also take over maintainership 😀 .

That is not a very nice way to avoide a discussion.
