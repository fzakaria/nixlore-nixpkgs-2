From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Sat, 08 Jul 2023 02:41:14 +0000
Message-ID: <240974.rc1256781767@nixpkgs.nixlore.dev>
In-Reply-To: <240974.patch.49e2fb7aaefe@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev> <240974.patch.49e2fb7aaefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#discussion_r1256781767
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -1,18 +1,29 @@
> [...]
> +  version = "4.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "SpacingBat3";
>      repo = "WebCord";
>      rev = "v${version}";
> -    sha256 = "sha256-530iWNvehImwSYt5HnZaqa4TAslrwxAOZi3gRm1K2/w=";
> +    sha256 = "sha256-E/WXAVSCNTDEDaz71LXOHUf/APFO2uSpkTRhlZfQp0E=";

use `hash =` instead of `sha256 =`
