From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts: Lint check-maintainer-github-handles.sh
Date: Sat, 04 Dec 2021 01:43:14 +0000
Message-ID: <147424.rc762368783@nixpkgs.nixlore.dev>
In-Reply-To: <147424.rc757191794@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev> <147424.rc757191794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424#discussion_r762368783
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
> @@ -62,5 +61,3 @@ export -f checkUser
>  nix-instantiate -A lib.maintainers --eval --strict --json \
>      | jq -r '.[]|.github|select(.)' \
>      | parallel -j5 checkUser
> -
> -# parallel -j100 checkUser ::: "eelco" "profpatsch" "Profpatsch" "a"

Documented, cheers.
