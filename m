From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Fri, 12 Feb 2021 01:06:58 +0000
Message-ID: <104694.rc574933829@nixpkgs.nixlore.dev>
In-Reply-To: <104694.rc574192165@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.rc574192165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r574933829
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3314,6 +3314,10 @@ in {
>  
>    kitchen = callPackage ../development/python-modules/kitchen { };
>  
> +  kivy = callPackage ../development/python-modules/kivy { inherit (pkgs) mesa; };

Applied.
