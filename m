From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charm: 0.8.5 -> 0.8.6
Date: Wed, 10 Feb 2021 23:53:18 +0000
Message-ID: <112694.rc574168948@nixpkgs.nixlore.dev>
In-Reply-To: <112694.patch.b1ba6b2c9012@nixpkgs.nixlore.dev>
References: <112694@nixpkgs.nixlore.dev> <112694.patch.b1ba6b2c9012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112694#discussion_r574168948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/charm/default.nix b/pkgs/applications/misc/charm/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "charmbracelet";
>      repo = "charm";
>      rev = "v${version}";
> -    sha256 = "0cgl5dpyzc4lciij9q9yghppiclrdnrl1jsbizfgh2an3s18ab8k";
> +    sha256 = "0mjq0yy60czsw40h5n515qmi6bbvhrddll4sn5r2q1nf9pvviqr6";
>    };
>  
>    vendorSha256 = "1spzawnk2fslc1m14dp8lx4vpnxwz7xgm1hxbpz4bqlqz1hfd6ax";

ldflags is missing -s -w. Also according to the doc in language frameworks the double quoting is not required despite it being an array.
