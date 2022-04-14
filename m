From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.levenshtein: fix 0.18.1 build
Date: Thu, 14 Apr 2022 06:19:00 +0000
Message-ID: <168547.rc850117087@nixpkgs.nixlore.dev>
In-Reply-To: <168547.rc850095287@nixpkgs.nixlore.dev>
References: <168547@nixpkgs.nixlore.dev> <168547.rc850095287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168547#discussion_r850117087
X-GitHub-Login: dotlambda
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

Oops, I meant to put this on the respective line in rapidfuzz-cpp
