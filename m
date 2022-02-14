From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Mon, 14 Feb 2022 19:32:05 +0000
Message-ID: <159212.rc806173578@nixpkgs.nixlore.dev>
In-Reply-To: <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r806173578
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5429,6 +5429,8 @@ with pkgs;
>  
>    fbvnc = callPackage ../tools/admin/fbvnc {};
>  
> +  febio-studio = libsForQt5.callPackage ../applications/science/biology/febio-studio {};

this is probably in the wrong section. there's one for `SCIENCE/BIOLOGY`, but `all-packages.nix` is a giant mess anyways -.-
