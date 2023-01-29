From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Sun, 29 Jan 2023 12:47:41 +0000
Message-ID: <213320.rc1089950759@nixpkgs.nixlore.dev>
In-Reply-To: <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r1089950759
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -92,6 +92,24 @@ let
>        description = lib.mdDoc "Push notifications to inform users of new messages or other pertinent information even when they have no XMPP clients online";
>      };
>  
> +    cloud_notify_encrypted = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = lib.mdDoc "Include encrypted text within cloud notifications for message preview with Siskin IM: https://xeps.tigase.net/docs/push-notifications/encrypt/";

```suggestion
      description = lib.mdDoc ''
        Include encrypted text within cloud notifications for message preview with Siskin IM.
        See <https://xeps.tigase.net/docs/push-notifications/encrypt/> for details.
      '';
```
similar for others.
