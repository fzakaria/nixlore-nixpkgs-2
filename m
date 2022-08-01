From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Mon, 01 Aug 2022 23:44:45 +0000
Message-ID: <183613.rc934997410@nixpkgs.nixlore.dev>
In-Reply-To: <183613.rc934971099@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.rc934971099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r934997410
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -33,3 +33,6 @@ d08ede042b74b8199dc748323768227b88efcf7c
>  
>  # fix indentation in mk-python-derivation.nix
>  d1c1a0c656ccd8bd3b25d3c4287f2d075faf3cf3
> +
> +# fix style in nixos/modules/services/web-apps/lemmy.nix
> +c0f0b4ef0bc01e446c94bfe705425eeb138d6b0d

It actually works in the same PR provided the PR is merged via a merge commit; the hashes to be included would be those of the constituent non-merge commits. But I agree that it might be good to ditch this for now since it wasn't readjusted during the last force-push.
