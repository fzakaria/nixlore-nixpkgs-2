From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-settings: init at 0.9.2
Date: Mon, 31 May 2021 16:07:09 +0000
Message-ID: <125093.rc642582744@nixpkgs.nixlore.dev>
In-Reply-To: <125093.rc642570731@nixpkgs.nixlore.dev>
References: <125093@nixpkgs.nixlore.dev> <125093.rc642570731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125093#discussion_r642582744
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-settings/default.nix b/pkgs/development/python-modules/typed-settings/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    click
> +  ];
> +
> +  meta = {
> +    description = "Typed settings based on attrs classes";
> +    homepage = "https://gitlab.com/sscherfke/typed-settings";
> +    license = lib.licenses.mit;
> +    maintainer = with lib.maintainers; [ fridh ];

oops, thank you for mentioning it. Pushed d4d1a000be22419dbe1f76f3f30bc3f52cb10d44
