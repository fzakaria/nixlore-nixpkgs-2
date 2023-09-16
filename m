From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hysteria: 2.0.0 -> 2.0.2
Date: Sat, 16 Sep 2023 22:37:45 +0000
Message-ID: <255485.rc1328016634@nixpkgs.nixlore.dev>
In-Reply-To: <255485.patch.f8def5438da2@nixpkgs.nixlore.dev>
References: <255485@nixpkgs.nixlore.dev> <255485.patch.f8def5438da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255485#discussion_r1328016634
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -4,12 +4,12 @@
> [...]
> +  version = "2.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "apernet";
>      repo = pname;
> -    rev = "e11762a196e4fcdbde728ef160bc3c6cfeb5bc6e";
> +    rev = "app/v${version}";
>      hash = "sha256-9Fo/qKcoZg8OYH4cok18rweA1PAFULOCJGTdUB8fbAU=";

Please update the hash.
