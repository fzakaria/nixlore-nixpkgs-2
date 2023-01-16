From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagelfar: init at 1.3.3
Date: Mon, 16 Jan 2023 12:50:57 +0000
Message-ID: <199106.rc1071206435@nixpkgs.nixlore.dev>
In-Reply-To: <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
References: <199106@nixpkgs.nixlore.dev> <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199106#discussion_r1071206435
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38597,4 +38597,6 @@ with pkgs;
>    tubekit = callPackage ../applications/networking/cluster/tubekit/wrapper.nix { };
>  
>    tubekit-unwrapped = callPackage ../applications/networking/cluster/tubekit { };
> +
> +  nagelfar = callPackage ../development/tools/nagelfar { };

Should probably go somewhere around alphabetical order.
