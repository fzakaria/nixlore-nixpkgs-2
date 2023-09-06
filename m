From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sensible-side-buttons: init at 1.0.6
Date: Wed, 06 Sep 2023 09:22:55 +0000
Message-ID: <253352.rc1317002677@nixpkgs.nixlore.dev>
In-Reply-To: <253352.rc1315670827@nixpkgs.nixlore.dev>
References: <253352@nixpkgs.nixlore.dev> <253352.rc1315670827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253352#discussion_r1317002677
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29105,6 +29105,8 @@ with pkgs;
>  
>    teensy-udev-rules = callPackage ../os-specific/linux/teensy-udev-rules { };
>  
> +  sensible-side-buttons-bin = callPackage ../os-specific/darwin/sensible-side-buttons-bin { };

I was recommended to use `bin` in another one of my pull requests. Without much information I guessed that when the package is not built from source we can package it as `bin`.

Since the binary itself will be `sensible-side-buttons-bin`, you requested this change?

Thank you.
