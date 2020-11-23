From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 20:30:43 +0000
Message-ID: <104694.rc528977631@nixpkgs.nixlore.dev>
In-Reply-To: <104694.rc528972690@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.rc528972690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r528977631
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3278,6 +3278,10 @@ in {
>  
>    kitchen = callPackage ../development/python-modules/kitchen { };
>  
> +  kivy = callPackage ../development/python-modules/kivy { };

Yep indeed. Fixed.
