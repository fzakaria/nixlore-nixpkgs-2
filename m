From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] microsoft-edge: Rewrite update script to use latest version
Date: Mon, 13 Mar 2023 15:57:47 +0000
Message-ID: <219395.rc1134215551@nixpkgs.nixlore.dev>
In-Reply-To: <219395.rc1133345613@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev> <219395.rc1133345613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395#discussion_r1134215551
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
> @@ -0,0 +1,81 @@
> [...]
> +
> +    print(textwrap.dedent(
> +        '''
> +        This script will update the default.nix file with the following contents:
> +        {}\n
> +        Are you sure you want to continue [y/N]?
> +        '''
> +    ).format(nix_expr))

> Of course, that is the intended way to use update scripts and why prompts are normally not done.

However, this `default.nix` creates three different packages. I'm not sure setting the update script for all these packages will cause problems or not.
