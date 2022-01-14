From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireless: enable PMF by default
Date: Fri, 14 Jan 2022 09:59:17 +0000
Message-ID: <154130.rc784710985@nixpkgs.nixlore.dev>
In-Reply-To: <154130.rc783799769@nixpkgs.nixlore.dev>
References: <154130@nixpkgs.nixlore.dev> <154130.rc783799769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154130#discussion_r784710985
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -175,6 +202,18 @@ in {
>          '';
>        };
>  
> +      opportunisticWPA3 = mkOption {

Name updated!
