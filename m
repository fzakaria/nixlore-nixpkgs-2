From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: add automaticRestart option
Date: Wed, 14 Jun 2023 14:01:41 +0000
Message-ID: <236025.rc1229673261@nixpkgs.nixlore.dev>
In-Reply-To: <236025.rc1222063352@nixpkgs.nixlore.dev>
References: <236025@nixpkgs.nixlore.dev> <236025.rc1222063352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236025#discussion_r1229673261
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

I'd say let's not have these options, they really feel like an implementation detail that doesn't need to be exposed to users. And yeah users can still customize the underlying options if really needed.
