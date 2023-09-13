From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Wed, 13 Sep 2023 08:12:50 +0000
Message-ID: <254741.rc1324144797@nixpkgs.nixlore.dev>
In-Reply-To: <254741.rc1323679237@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.rc1323679237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1324144797
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manual.md.in b/doc/manual.md.in
> @@ -13,3 +13,7 @@ builders.md
>  development.md
>  contributing.md
>  ```
> +
> +```{=include=} appendix
> +platform-support.appendix.md
> +```

Right, although it's RFC046 that stated this should be an appendix:

> The definition of support tiers and a list of platforms with the corresponding support tiers is added as an appendix to the Nixpkgs manual. 

Not really sure how binding that is. And yes, we're not exactly implementing that RFC here, but assuming one day it will be implemented (unlikely IMO), and assuming it's binding, then we would have to relocate the section to an appendix, which would be bad.
