From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: remove myself as a maintainer
Date: Tue, 02 Feb 2021 16:11:39 +0000
Message-ID: <111567.rc568729237@nixpkgs.nixlore.dev>
In-Reply-To: <111567.rc567845449@nixpkgs.nixlore.dev>
References: <111567@nixpkgs.nixlore.dev> <111567.rc567845449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111567#discussion_r568729237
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

> That is not a very nice way to avoide a discussion.

Until we have a rule somewhere, this seems like one of those typical bike shedding points where one reviewer tells you to do A and another reviewer tells you to do B. IMO it is not worth holding up PRs or using people's valuable time (both of the reviewer and of the submitter) for personal preferences where there is no consensus.

Removing `maintainers` or making it an empty list, I don't care either way. If we want to have consistency, we should write this down in the manual and update the derivations that do not have a `maintainers` field. Until then, I don't think it's worth making requests either way in reviews, it's like debating spaces vs. tabs.
