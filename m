From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: build from source
Date: Thu, 14 Sep 2023 05:31:31 +0000
Message-ID: <254251.rc1325374108@nixpkgs.nixlore.dev>
In-Reply-To: <254251.rc1323087867@nixpkgs.nixlore.dev>
References: <254251@nixpkgs.nixlore.dev> <254251.rc1323087867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254251#discussion_r1325374108
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -1,24 +1,37 @@
> [...]
> +    owner = "tabulapdf";
> +    repo = "tabula-java";
> +    rev = "v${version}";
> +    hash = "sha256-lg8/diyGhfkUU0w7PEOlxb1WNpJZVDDllxMMsTIU/Cw=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  mvnHash = "sha256-//JxO7UpU9pxUghfmyUZWhgfxAfy6wHAuwZ6muVk6BE=";

Thanks, updated!
