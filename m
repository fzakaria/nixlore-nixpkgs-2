From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 11:33:19 +0000
Message-ID: <141794.rc734461032@nixpkgs.nixlore.dev>
In-Reply-To: <141794.rc734459147@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.rc734459147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734461032
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -1,42 +1,62 @@
> [...]
>    # On Darwin the installer tries to symlink the help files into a system
>    # directory
>    patches = [ ./no_symbolic_links.patch ];
>  
>    # Correct mysql_config query
>    patchPhase = ''
> -      substituteInPlace configure --replace "--libmysqld-libs" "--libs"
> +    substituteInPlace configure --replace "--libmysqld-libs" "--libs"

I'm not proposing this change. This was already there. I only fixed the identation. But yes, I can add your comment. The point being I don't know if this part is still valid or not because I haven't fully packaged the application.
