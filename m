From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts: Lint check-maintainer-github-handles.sh
Date: Fri, 26 Nov 2021 02:29:51 +0000
Message-ID: <147424.rc757193521@nixpkgs.nixlore.dev>
In-Reply-To: <147424.rc757191794@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev> <147424.rc757191794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424#discussion_r757193521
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

If you can explain why, I could include that in the comment. As it stands, I feel like that just looks like accidentally committed test code.
