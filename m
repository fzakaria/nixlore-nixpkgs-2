From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: authType option
Date: Wed, 19 Jul 2023 17:51:59 +0000
Message-ID: <243850.rc1268443453@nixpkgs.nixlore.dev>
In-Reply-To: <243850.patch.c4d28ff16125@nixpkgs.nixlore.dev>
References: <243850@nixpkgs.nixlore.dev> <243850.patch.c4d28ff16125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243850#discussion_r1268443453
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -122,6 +123,12 @@ in
>        default = "freshrss";
>        description = lib.mdDoc "User under which Freshrss runs.";
>      };
> +
> +    authType = mkOption {
> +      type = types.enum [ "form" "http_auth" "none" ];
> +      default = "form";
> +      description = mdDoc "Authentication type for FreshRss.";

```suggestion
      description = mdDoc "Authentication type for FreshRSS.";
```
