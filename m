From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Sat, 30 Jan 2021 13:19:25 +0000
Message-ID: <98865.rc567245293@nixpkgs.nixlore.dev>
In-Reply-To: <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r567245293
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19285,6 +19306,7 @@ in
>  
>    # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
>    linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
> +  linuxPackages_next = args: linuxPackagesFor (pkgs.linux_next args);

Please add example usage somewhere.
