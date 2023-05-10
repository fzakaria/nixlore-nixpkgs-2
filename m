From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.{shiboken,pyside}6: init at 6.5.0
Date: Wed, 10 May 2023 12:55:26 +0000
Message-ID: <230986.rc1189869773@nixpkgs.nixlore.dev>
In-Reply-To: <230986.rc1189798688@nixpkgs.nixlore.dev>
References: <230986@nixpkgs.nixlore.dev> <230986.rc1189798688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230986#discussion_r1189869773
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # see similar issue: 202262
> +    # libxcrypt is required for crypt.h for building older python modules
> +    libxcrypt
> +  ]);
> +
> +  meta = with lib; {
> +    description = "Generator for the pyside6 Qt bindings";
> +    license = with licenses; [ gpl2 lgpl21 ];

Updated :+1:
