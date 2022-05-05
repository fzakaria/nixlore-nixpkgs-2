From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 05 May 2022 06:01:54 +0000
Message-ID: <169296.rc865576630@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc865377525@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc865377525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865576630
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/mkDerivation.nix b/pkgs/development/libraries/qt-6/mkDerivation.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +let
> +  args_ = {
> +
> +    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ wrapQtAppsHook ];
> +
> +  };
> +in

This mkDerivation is legacy since https://github.com/NixOS/nixpkgs/pull/108888, so maybe a major Qt update is a good reason to throw it out finally?
