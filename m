From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.levenshtein: fix 0.18.1 build
Date: Thu, 14 Apr 2022 05:40:40 +0000
Message-ID: <168547.rc850099530@nixpkgs.nixlore.dev>
In-Reply-To: <168547.rc850095287@nixpkgs.nixlore.dev>
References: <168547@nixpkgs.nixlore.dev> <168547.rc850095287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168547#discussion_r850099530
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidfuzz-capi/default.nix b/pkgs/development/python-modules/rapidfuzz-capi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  pythonImportsCheck = [ "rapidfuzz_capi" ];
> +
> +  meta = with lib; {
> +    description = "C-API of RapidFuzz, which can be used to extend RapidFuzz from separate packages";
> +    homepage = "https://github.com/maxbachmann/rapidfuzz_capi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dotlambda ];

@dotlambda ? https://github.com/NixOS/nixpkgs/pull/168580/commits/28b65c3cb02f91a37c71eb4baf76acf480fde848#diff-7051ba4a27a1aa6bb264875507a22237c6aaf3566a13335c6c96f76593be5314

i'm probably going to remove this file and wait for your pr to get merged
