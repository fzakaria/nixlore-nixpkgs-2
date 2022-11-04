From: "O8888" <O8888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: init at 0.10.0
Date: Fri, 04 Nov 2022 18:36:31 +0000
Message-ID: <199546.rc1014345816@nixpkgs.nixlore.dev>
In-Reply-To: <199546.rc1014341153@nixpkgs.nixlore.dev>
References: <199546@nixpkgs.nixlore.dev> <199546.rc1014341153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199546#discussion_r1014345816
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -482,6 +482,8 @@ with pkgs;
>  
>    expressvpn = callPackage ../applications/networking/expressvpn { };
>  
> +  figma = callPackage ../applications/graphics/figma {};

I have rename it
