From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Thu, 13 Jul 2023 14:56:27 +0000
Message-ID: <241497.rc1262685971@nixpkgs.nixlore.dev>
In-Reply-To: <241497.rc1252939233@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev> <241497.rc1252939233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#discussion_r1262685971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -15,6 +15,7 @@ let
>      APP_NAME = ${cfg.appName}
>      RUN_USER = ${cfg.user}
>      RUN_MODE = prod
> +    WORK_PATH = ${cfg.stateDir}

TLDR but extraConfig is deprecated and we should remove it rather sooner than later.
