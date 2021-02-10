From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 10 Feb 2021 21:04:55 +0000
Message-ID: <109561.rc574075587@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc574074408@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc574074408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574075587
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -704,7 +704,7 @@ in {
>        '';
>        environment.PYTHONPATH = makeSearchPathOutput "lib" cfg.package.python.sitePackages [ pluginsEnv ];
>        serviceConfig = {
> -        Type = "notify";
> +        Type = "simple";

Should be fixed
