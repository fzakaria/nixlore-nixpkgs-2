From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 04:42:06 +0000
Message-ID: <213320.rc2246881641@nixpkgs.nixlore.dev>
In-Reply-To: <213320.rc2246616817@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.rc2246616817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2246881641
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -99,6 +99,33 @@ let
>        description = "Push notifications to inform users of new messages or other pertinent information even when they have no XMPP clients online";
>      };
>  
> +    cloud_notify_encrypted = mkOption {

Yes, that's what I'm using in my home configuration, so I haven't actually been using this PR

I wasn't aware of muc_offline_delivery though (it's been a while I last looked at it), that might explain why my siskin user isn't getting notifications reliably; I'll update the PR with your suggestion and test over the weekend.
