From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 00:20:47 +0000
Message-ID: <213320.rc2246616817@nixpkgs.nixlore.dev>
In-Reply-To: <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2246616817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -99,6 +99,33 @@ let
>        description = "Push notifications to inform users of new messages or other pertinent information even when they have no XMPP clients online";
>      };
>  
> +    cloud_notify_encrypted = mkOption {

I only found out today that there is an extraModules option. We can just use that one, right?
