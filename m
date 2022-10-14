From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickstack: init at unstable-2021-01-26
Date: Fri, 14 Oct 2022 12:45:59 +0000
Message-ID: <190335.rc995720793@nixpkgs.nixlore.dev>
In-Reply-To: <190335.patch.563733036d51@nixpkgs.nixlore.dev>
References: <190335@nixpkgs.nixlore.dev> <190335.patch.563733036d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190335#discussion_r995720793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quickstack/default.nix b/pkgs/development/tools/quickstack/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      name = "find-deps-better.patch";
> +      url = "https://github.com/lheckemann/quickstack/commit/c6bc165e6ea3c03af8769f216f9f437d9021257b.patch";
> +      sha256 = "sha256-uCG75XAQQLcnye9S/MeIP77xhIVFOrF5MIni0941LVs=";
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Tool for low-overhead stack traces";

Missing website
