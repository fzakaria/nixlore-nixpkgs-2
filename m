From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Sat, 08 Oct 2022 10:54:17 +0000
Message-ID: <194578.rc990626339@nixpkgs.nixlore.dev>
In-Reply-To: <194578.patch.9f7914afa2cd@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev> <194578.patch.9f7914afa2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#discussion_r990626339
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -46,19 +51,20 @@ let
> [...]
>      rev = version;
> -    sha256 = "sha256-OiSejQovSmhItrnrQlcVp9PCDRgAhuxTinSpXbH8bo0=";
> +    sha256 = "sha256-+4H1BjEgxqkAEvRyr2Tg3wXutnMvlYQEdT5jz644fMA=";
>      fetchSubmodules = true;
>    };
>  
>    patches = [
>      # Lets obs-browser build against CEF 90.1.0+

Do we still need this patch?
