From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jrnl: 1.9.8 -> 2.7
Date: Wed, 10 Feb 2021 22:35:52 +0000
Message-ID: <112684.rc574127232@nixpkgs.nixlore.dev>
In-Reply-To: <112684.patch.3efd6fe92245@nixpkgs.nixlore.dev>
References: <112684@nixpkgs.nixlore.dev> <112684.patch.3efd6fe92245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112684#discussion_r574127232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jrnl/default.nix b/pkgs/applications/misc/jrnl/default.nix
> @@ -1,30 +1,44 @@
>  { lib
> +, fetchFromGitHub
>  , python3
>  }:
>  
>  with python3.pkgs;

Maybe we can move this to the place it is needed.
