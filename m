From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix typos
Date: Sun, 18 Dec 2022 16:35:04 +0000
Message-ID: <206646.rc1051630398@nixpkgs.nixlore.dev>
In-Reply-To: <206646.rc1051572563@nixpkgs.nixlore.dev>
References: <206646@nixpkgs.nixlore.dev> <206646.rc1051572563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206646#discussion_r1051630398
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -146,7 +146,7 @@ let
>      ]))];
>      description = lib.mdDoc (descriptionGeneric optionName);
>    };
> -  optionBandwith = optionName: mkOption {
> +  optionBandwidth = optionName: mkOption {

I think this is a let binding that shouldn't break any backwards compatibility
