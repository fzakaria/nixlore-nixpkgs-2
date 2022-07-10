From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-secret-service: unstable-2020-04-12 -> unstable-2022-03-21
Date: Sun, 10 Jul 2022 19:42:02 +0000
Message-ID: <168879.rc917438361@nixpkgs.nixlore.dev>
In-Reply-To: <168879.rc917392543@nixpkgs.nixlore.dev>
References: <168879@nixpkgs.nixlore.dev> <168879.rc917392543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168879#discussion_r917438361
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -55,6 +78,8 @@ python3.pkgs.buildPythonApplication rec {
>      homepage = "https://github.com/mdellweg/pass_secret_service/";
>      license = lib.licenses.gpl3Only;
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ jluttine ];
> +    maintainers = with lib.maintainers; [ jluttine aidalgol ];
>    };
> +
> +  passthru.tests.pass-secret-service = nixosTests.pass-secret-service;

Moved.
