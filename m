From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Fri, 03 Sep 2021 15:41:30 +0000
Message-ID: <136605.rc701995243@nixpkgs.nixlore.dev>
In-Reply-To: <136605.rc701994008@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev> <136605.rc701994008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#discussion_r701995243
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -570,6 +570,12 @@ in {
>          -w ${./update-users-groups.pl} ${spec}
>        '';
>  
> +    system.dryActivationScripts.users = stringAfter [ ]

This idea sounds better than mine, thank you for the suggestion. Going to force-push soon-ish
