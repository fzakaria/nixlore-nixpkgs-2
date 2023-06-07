From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 07 Jun 2023 03:40:28 +0000
Message-ID: <236295.rc1220789114@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1220789114
X-GitHub-Login: CobaltCause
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

I tried to add a `mkRemovedOptionModule` for this but it caused evals to fail. Is there something else I need to use for this, or is it okay to just remove the option?
