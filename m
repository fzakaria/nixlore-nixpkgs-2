From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Tue, 24 Nov 2020 20:18:54 +0000
Message-ID: <93196.rc529853199@nixpkgs.nixlore.dev>
In-Reply-To: <93196.rc455478979@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.rc455478979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r529853199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -35,29 +36,29 @@ let
> [...]
> +    url = "https://github.com/gpg/pinentry.git";
> +    ref = "${version}";
>    };
>  
>    nativeBuildInputs = [ pkgconfig autoreconfHook ]
>      ++ concatMap(f: flavorInfo.${f}.nativeBuildInputs or []) enabledFlavors;
> -  buildInputs = [ libgpgerror libassuan libcap libsecret ]
> +  buildInputs = [ libgpgerror libassuan libcap libsecret texinfo]

Can you clean this up?
