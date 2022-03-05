From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:33:46 +0000
Message-ID: <162624.rc820135230@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.6959e91eb6b1@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.6959e91eb6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820135230
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    oauthlib
> +    requests_oauthlib
> +    pyjwt
> +    cryptography
> +    defusedxml
> +    python3-openid
> +  ];
> +

Add `pythonImportsCheck` to test whether the resulting package can be imported.
