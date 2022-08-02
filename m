From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Tue, 02 Aug 2022 01:01:48 +0000
Message-ID: <184409.rc935025481@nixpkgs.nixlore.dev>
In-Reply-To: <184409.rc935024356@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.rc935024356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r935025481
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30384,6 +30384,10 @@ with pkgs;
>      inherit (xfce) xfce4-dev-tools;
>    };
>  
> +  lightdm_slick_greeter = callPackage ../applications/display-managers/lightdm-slick-greeter {

Yeah, I was a bit confused on whether or not I should use underscores or dashes. I'll change it to that.
