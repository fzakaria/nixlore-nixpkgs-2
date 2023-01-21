From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sat, 21 Jan 2023 01:33:13 +0000
Message-ID: <211615.rc1083220428@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082838869@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082838869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083220428
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36990,6 +36990,8 @@ with pkgs;
>  
>    cups-filters = callPackage ../misc/cups/filters.nix { };
>  
> +  libcupsfilters = callPackage ../misc/cups/libcupsfilters.nix { };

> a bit of a free-for-all

that's a very adept description (:
