From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan.arcan: 0.6.1 -> 0.6.1.1
Date: Sun, 15 May 2022 00:13:25 +0000
Message-ID: <173056.rc873088237@nixpkgs.nixlore.dev>
In-Reply-To: <173056.rc873072382@nixpkgs.nixlore.dev>
References: <173056@nixpkgs.nixlore.dev> <173056.rc873072382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173056#discussion_r873088237
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -48,13 +48,13 @@
> [...]
> +  version = "0.6.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "letoram";
>      repo = "arcan";
>      rev = version;
> -    hash = "sha256-2do4+6KB0AAcJk22mN0IA/e/bPaeGipLjI4RSTPqLBg=";
> +    sha256 = "1xxx4k7007ljn0r4f6bhhksharc7y8qgxfhdrjq76v46482mmlpr";

:+1: Is `hash` prefered in general in nixpkgs or is it a preference of yours (I've always used sha256 for some reason).
