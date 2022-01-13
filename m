From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Thu, 13 Jan 2022 15:23:11 +0000
Message-ID: <154773.rc784061826@nixpkgs.nixlore.dev>
In-Reply-To: <154773.rc783300689@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.rc783300689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r784061826
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5946,6 +5946,8 @@ in {
>  
>    piexif = callPackage ../development/python-modules/piexif { };
>  
> +  pijuice = callPackage ../development/python-modules/pijuice { };

Yes, it has both.  `pijuce_cli` is a command line configuration tool.  The library also provides a \pijuice` import which allows programmatic configuration of the device.
