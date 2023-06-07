From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: add automaticRestart option
Date: Wed, 07 Jun 2023 19:24:07 +0000
Message-ID: <236025.rc1222063352@nixpkgs.nixlore.dev>
In-Reply-To: <236025.patch.2e582d4edc75@nixpkgs.nixlore.dev>
References: <236025@nixpkgs.nixlore.dev> <236025.patch.2e582d4edc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236025#discussion_r1222063352
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -155,6 +159,27 @@ in
>        description = lib.mdDoc "The Invidious package to use.";
>      };
>  
> +    automaticRestart = {

Do we need these options at all? Is there ever a reason why somebody would not want the auto-restarting behavior or customize its timing? Because if not we don't need to introduce these options
