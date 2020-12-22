From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MediaElch: init at 2.8.2
Date: Tue, 22 Dec 2020 18:00:50 +0000
Message-ID: <107270.rc547420634@nixpkgs.nixlore.dev>
In-Reply-To: <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
References: <107270@nixpkgs.nixlore.dev> <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107270#discussion_r547420634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22746,6 +22746,8 @@ in
>  
>    meh = callPackage ../applications/graphics/meh {};
>  
> +  mediaelch = libsForQt5.callPackage ../applications/misc/mediaelch { };

that is not sorted alphabetically.
