From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urlextract: init at 1.3.0
Date: Wed, 29 Sep 2021 09:26:43 +0000
Message-ID: <139814.rc718324866@nixpkgs.nixlore.dev>
In-Reply-To: <139814.patch.460d5cfd4354@nixpkgs.nixlore.dev>
References: <139814@nixpkgs.nixlore.dev> <139814.patch.460d5cfd4354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139814#discussion_r718324866
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlextract/default.nix b/pkgs/development/python-modules/urlextract/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "test_dns_cache_negative"
> +    "test_dns_cache_reuse"
> +  ];
> +
> +  pythonImportsCheck = [ pname ];
> +
> +  meta = with lib; {
> +    description = "Collects and extracts URLs from given text.";

No period at the end.

```suggestion
    description = "Collects and extracts URLs from given text";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
