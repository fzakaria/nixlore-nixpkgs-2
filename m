From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 01:19:34 +0000
Message-ID: <97171.rc483894038@nixpkgs.nixlore.dev>
In-Reply-To: <97171.rc483893077@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.rc483893077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r483894038
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -102,7 +122,7 @@ in
>  
>    config = {
>  
> -    environment.systemPackages = requiredPackages;
> +    environment.systemPackages = requiredPackages ++ defaultPackages;

sure. good catch!
