From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Tue, 02 Aug 2022 00:58:55 +0000
Message-ID: <184409.rc935024356@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r935024356
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30384,6 +30384,10 @@ with pkgs;
>      inherit (xfce) xfce4-dev-tools;
>    };
>  
> +  lightdm_slick_greeter = callPackage ../applications/display-managers/lightdm-slick-greeter {

Not sure if `lightdm-slick-greeter` will be a better attribute name? (FYI I am renaming lightdm_gtk_greeter to lightdm-gtk-greeter in #184454)
