From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argyllcms: 2.2.0 -> 2.2.1
Date: Wed, 22 Sep 2021 19:31:35 +0000
Message-ID: <138953.rc714248278@nixpkgs.nixlore.dev>
In-Reply-To: <138953.patch.bcd383fdee2a@nixpkgs.nixlore.dev>
References: <138953@nixpkgs.nixlore.dev> <138953.patch.bcd383fdee2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138953#discussion_r714248278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -4,24 +4,22 @@
> [...]
>      # Kind of flacky URL, it was reaturning 406 and inconsistent binaries for a
>      # while on me. It might be good to find a mirror
>      url = "https://www.argyllcms.com/Argyll_V${version}_src.zip";
> -    sha256 = "sha256-EcVwYJfJbWWXl58O3ulsrWgUYTgR4uWdMgb0Z140Pu4=";
> +    sha256 = "sha256-umY3wQfG26Okqnw+MCUnlwWTAyJ6MR/FHe5oe61KBh0=";
>    };
>  
> -  patches = [ ./gcc5.patch ];

Please delete the patch.
