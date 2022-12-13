From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 21:30:17 +0000
Message-ID: <205190.rc1047772265@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1047772265
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/path.sh b/lib/tests/path.sh
> @@ -0,0 +1,186 @@
> [...]
> +    --arg libpath "$TEST_LIB" \
> +    --arg stringsDir "$tmp/strings" \
> +    "$TEST_LIB"/tests/pathNormalise.nix \
> +    >"$tmp/result.json"
> +
> +# Uses some jq magic to turn the resulting attribute set into an associative
> +# bash array assignment
> +declare -A normalised_result="($(jq '

And `jq` of course too
