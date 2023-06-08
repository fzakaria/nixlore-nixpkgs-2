From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 08 Jun 2023 01:11:11 +0000
Message-ID: <236295.rc1222337946@nixpkgs.nixlore.dev>
In-Reply-To: <236295.rc1220789114@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.rc1220789114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1222337946
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -47,10 +69,6 @@ in
>            description = lib.mdDoc "Port where lemmy should listen for incoming requests.";
>          };
>  
> -        options.federation = {
> -          enabled = mkEnableOption (lib.mdDoc "activitypub federation");
> -        };
> -

There is a warnings options in services , you should be able to grep it in other modules. (Let me know if you dont find it and i can have a look at it tomorrow morning )
