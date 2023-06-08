From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 08 Jun 2023 00:59:46 +0000
Message-ID: <236295.rc1222331667@nixpkgs.nixlore.dev>
In-Reply-To: <236295.rc1220789114@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.rc1220789114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1222331667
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

You need to add a warning that the option has been moved, and a note in the release notes fr the next release.
