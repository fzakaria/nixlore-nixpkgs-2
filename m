From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Mon, 16 Jun 2025 00:17:28 +0000
Message-ID: <230775.rc2148874235@nixpkgs.nixlore.dev>
In-Reply-To: <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev> <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#discussion_r2148874235
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -2,44 +2,52 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "obs-backgroundremoval";
> -  version = "0.5.16";
> +  version = "1.1.13";
>  
>    src = fetchFromGitHub {
> -    owner = "royshil";
> +    owner = "occ-ai";

It's unclear to me why this change happens here.
It seems that that redirects to `royshil/obs-backgroundremoval` (ATM) but I don't understand why we're using this instead of directly the source repo.
