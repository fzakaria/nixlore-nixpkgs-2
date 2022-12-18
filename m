From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix typos
Date: Sun, 18 Dec 2022 10:34:01 +0000
Message-ID: <206646.rc1051572563@nixpkgs.nixlore.dev>
In-Reply-To: <206646.patch.6bb0dbf91fee@nixpkgs.nixlore.dev>
References: <206646@nixpkgs.nixlore.dev> <206646.patch.6bb0dbf91fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206646#discussion_r1051572563
X-GitHub-Login: fricklerhandwerk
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

That one probably needs an alias for backwards compatibility.
