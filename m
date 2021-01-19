From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.url-normalize: init at 1.4.3
Date: Tue, 19 Jan 2021 18:20:35 +0000
Message-ID: <109994.rc560388374@nixpkgs.nixlore.dev>
In-Reply-To: <109994.patch.2837ce664fd0@nixpkgs.nixlore.dev>
References: <109994@nixpkgs.nixlore.dev> <109994.patch.2837ce664fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109994#discussion_r560388374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/url-normalize/default.nix b/pkgs/development/python-modules/url-normalize/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "url_normalize" ];
> +
> +  meta = with lib; {
> +    description = "URL normalization for Python";
> +    homepage = "https://github.com/niksite/url-normalize";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
