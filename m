From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 14:37:37 +0000
Message-ID: <98044.rc488720552@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488654318@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488654318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488720552
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1124,6 +1124,8 @@ in
>  
>    passExtensions = recurseIntoAttrs pass.extensions;
>  
> +  passwordsafe = callPackage ../applications/misc/passwordsafe { };

Hey, a gnome maintainer found this :grin: In the case of any gtk application pinging a gnome maintainer is necessary because gtk packaging can be confusing. We're on the fence with there being `gnome3.*` at all, so I'd `gnome-passwordsafe` would be the best attribute for nixpkgs cc @jtojnar
