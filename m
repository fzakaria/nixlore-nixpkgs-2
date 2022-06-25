From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.gateway: init at 213.5744.213
Date: Sat, 25 Jun 2022 18:44:59 +0000
Message-ID: <148035.rc906712933@nixpkgs.nixlore.dev>
In-Reply-To: <148035.patch.0333fd791901@nixpkgs.nixlore.dev>
References: <148035@nixpkgs.nixlore.dev> <148035.patch.0333fd791901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148035#discussion_r906712933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -69,6 +69,24 @@ let
> [...]
> +        inherit description license;
> +        longDescription = ''
> +          Experience a new compact application that connects you to
> +          any of your remote machines  via SSH without any hassle.
> +          It serves as a single entry point to all your remote work,
> +          and you don’t even need to have a JetBrains IDE installed.
> +        '';
> +        maintainers = with maintainers; [ ];

You need to add yourself here
