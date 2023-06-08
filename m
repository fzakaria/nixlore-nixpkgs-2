From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: add automaticRestart option
Date: Thu, 08 Jun 2023 07:42:25 +0000
Message-ID: <236025.rc1222587529@nixpkgs.nixlore.dev>
In-Reply-To: <236025.rc1222063352@nixpkgs.nixlore.dev>
References: <236025@nixpkgs.nixlore.dev> <236025.rc1222063352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236025#discussion_r1222587529
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -155,6 +159,27 @@ in
>        description = lib.mdDoc "The Invidious package to use.";
>      };
>  
> +    automaticRestart = {

I genuinely don't know. I don't mind having no option. If a user wants to disable it, he can always manually set `systemd.services.invidious.serviceConfig.runtimeMaxSec = "0"`.

However I don't feel like adding those options is a problem.

-> Both solutions are fine to me.
