From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Mon, 29 Nov 2021 10:10:20 +0000
Message-ID: <147784.rc758212350@nixpkgs.nixlore.dev>
In-Reply-To: <147784.patch.65f1b8c6ae2f@nixpkgs.nixlore.dev>
References: <147784@nixpkgs.nixlore.dev> <147784.patch.65f1b8c6ae2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784#discussion_r758212350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -77,6 +77,7 @@ let
>  
>      unitConfig = {
>        ConditionPathExists = "!/var/lib/acme/.minica/key.pem";
> +      StartLimitIntervalSec = 0;

Can we get c31b03a92021e1bf3786573f51dd90ea50bbd53a as a separate PR?
