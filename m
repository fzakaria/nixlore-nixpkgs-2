From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Fri, 19 May 2023 06:44:17 +0000
Message-ID: <232631.rc1198603704@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1198578693@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1198578693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1198603704
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    wrapQtAppsHook
> +  ];
> +
> +  buildPhase = ''
> +    qmake ${appname}.pro CONFIG+=release

Sorry, I missed the `make` command.
Then, could you please add "runHook" like installPhase?
