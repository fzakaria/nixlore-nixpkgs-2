From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightgbm: init at 2023-02-18
Date: Mon, 24 Apr 2023 00:01:57 +0000
Message-ID: <216971.rc1174675418@nixpkgs.nixlore.dev>
In-Reply-To: <216971.rc1174672590@nixpkgs.nixlore.dev>
References: <216971@nixpkgs.nixlore.dev> <216971.rc1174672590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216971#discussion_r1174675418
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lightgbm/default.nix b/pkgs/development/libraries/lightgbm/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +      cp -r com $out
> +      cp -r lightgbmlib.jar $out
> +    '' + ''
> +    '' + lib.optionalString javaWrapper ''
> +      cp -r java $out
> +      cp -r com $out
> +      cp -r lightgbmlib.jar $out
> +    '' + lib.optionals rLibrary ''

Thanks for the help! Giving this a try now.
