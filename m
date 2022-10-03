From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Mon, 03 Oct 2022 17:44:52 +0000
Message-ID: <194236.rc986063631@nixpkgs.nixlore.dev>
In-Reply-To: <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev> <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236#discussion_r986063631
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
> @@ -1,56 +1,55 @@
> [...]
> -    lazy-object-proxy
>      more-itertools
>      openapi-schema-validator
>      openapi-spec-validator
>      parse
> -    six
>      werkzeug
>    ];

I think this requires `pathable` (in place of `dictpath`) and, on Python 3.8 and lower, `typing-extensions`.
