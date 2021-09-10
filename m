From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Fri, 10 Sep 2021 15:59:45 +0000
Message-ID: <134282.rc706297619@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r706297619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    iso8601
> +    netifaces
> +    dogpile_cache
> +    cryptography
> +    importlib-metadata
> +  ];
> +
> +  # Of ~3800 tests, ~10 are flaky. Maybe at some point this will be fixed and we can enable checks

Just disable those 10.
