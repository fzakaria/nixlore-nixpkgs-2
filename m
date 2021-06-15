From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:09:51 +0000
Message-ID: <126894.rc651375727@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.2588c8d4cdb2@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.2588c8d4cdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651375727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wiggle/default.nix b/pkgs/development/tools/wiggle/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  
> -  name = "wiggle-1.3";
> +  pname = "wiggle";
> +  version = "1.3";
>  
>    src = fetchurl {
> -    url = "https://github.com/neilbrown/wiggle/archive/v1.3.tar.gz";
> +    url = "https://github.com/neilbrown/${pname}/archive/v${version}.tar.gz";

Let me fix that in another PR and use fetchFromGitHub.
