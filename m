From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sensible-side-buttons: init at 1.0.6
Date: Sat, 02 Mar 2024 22:37:01 +0000
Message-ID: <253352.rc1510092705@nixpkgs.nixlore.dev>
In-Reply-To: <253352.rc1315670827@nixpkgs.nixlore.dev>
References: <253352@nixpkgs.nixlore.dev> <253352.rc1315670827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253352#discussion_r1510092705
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

@drupol How do you want to proceed here? 🙂
