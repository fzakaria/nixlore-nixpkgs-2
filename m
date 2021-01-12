From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Tue, 12 Jan 2021 21:53:39 +0000
Message-ID: <109178.rc556120023@nixpkgs.nixlore.dev>
In-Reply-To: <109178.patch.afb2191c5f47@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev> <109178.patch.afb2191c5f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#discussion_r556120023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
> @@ -17,5 +17,6 @@ buildGoModule rec {
>      homepage = "https://github.com/bouk/babelfish";
>      license = licenses.mit;
>      maintainers = with maintainers; [ bouk kevingriffin ];
> +    platforms = platforms.unix;

This is set by buildGoModule https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L236

> Otherwise, Hydra will not build it, and it won't be substitutable from the cache.

I don't think that is true anymore but I am not researching that now.
