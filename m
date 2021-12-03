From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Fri, 03 Dec 2021 19:49:59 +0000
Message-ID: <145610.rc762203308@nixpkgs.nixlore.dev>
In-Reply-To: <145610.rc762157513@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.rc762157513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r762203308
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4400,6 +4400,7 @@ with pkgs;
>  
>    curl = curlMinimal.override ({
>      idnSupport = true;
> +    zstdSupport = true;

https://archlinux.org/packages/core/x86_64/curl/ - ArchLinux already used by default.
