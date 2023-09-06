From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sensible-side-buttons: init at 1.0.6
Date: Wed, 06 Sep 2023 09:35:47 +0000
Message-ID: <253352.rc1317018414@nixpkgs.nixlore.dev>
In-Reply-To: <253352.rc1315670827@nixpkgs.nixlore.dev>
References: <253352@nixpkgs.nixlore.dev> <253352.rc1315670827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253352#discussion_r1317018414
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29105,6 +29105,8 @@ with pkgs;
>  
>    teensy-udev-rules = callPackage ../os-specific/linux/teensy-udev-rules { };
>  
> +  sensible-side-buttons-bin = callPackage ../os-specific/darwin/sensible-side-buttons-bin { };

Let me ask to one of my colleague about this... 

@AndersonTorres What's your point of view on this?
