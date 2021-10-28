From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fonttools: 4.21.1 -> 4.26.2; psautohint: 2.3.0 -> 2.3.1; afdko: 3.5.1 -> 3.7.1; nototools: 0.2.13 -> 0.2.16
Date: Thu, 28 Oct 2021 19:03:11 +0000
Message-ID: <140650.rc738670957@nixpkgs.nixlore.dev>
In-Reply-To: <140650.rc738566807@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev> <140650.rc738566807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650#discussion_r738670957
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -124,6 +124,11 @@ in
>        sha256 = "0dy7px7wfl6bqkfzz82jm4gvbjp338ddsx0mwfl6m7z48l7ng4v6";
>      };
>  
> +    makeFlags = [
> +      # TODO(@sternenseemann): remove me when noto-fonts-emoji has Unicode 14.0

I always type it in manually, it is just a convention I picked up elsewhere and saw being used by some in nixpkgs as well (i. e. `ag "TODO\\("` in nixpkgs. Doesn't really need any fancy tooling (but could…).
