From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeycomb-refinery: init at 1.19.0
Date: Thu, 10 Nov 2022 23:43:09 +0000
Message-ID: <200424.rc1019707820@nixpkgs.nixlore.dev>
In-Reply-To: <200424.patch.bb6bd4411000@nixpkgs.nixlore.dev>
References: <200424@nixpkgs.nixlore.dev> <200424.patch.bb6bd4411000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200424#discussion_r1019707820
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/honeycomb/refinery/default.nix b/pkgs/servers/tracing/honeycomb/refinery/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ./0001-add-NO_REDIS_TEST-env-var-that-disables-Redis-requir.patch
> +  ];
> +
> +  excludedPackages = [ "cmd/test_redimem" ];
> +
> +  ldflags = [ "-X main.BuildID=${version}" ];
> +
> +  vendorSha256 = "sha256-16PG3wXD0R/0xOVXHRuDselrebGvNyAzK9Gq+0SHk8U=";

```suggestion
  vendorHash = "sha256-16PG3wXD0R/0xOVXHRuDselrebGvNyAzK9Gq+0SHk8U=";
```
