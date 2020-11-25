From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uudeview: don't hardeningDisable format
Date: Wed, 25 Nov 2020 22:47:52 +0000
Message-ID: <99403.rc530680692@nixpkgs.nixlore.dev>
In-Reply-To: <99403.patch.60f8a42d3aa8@nixpkgs.nixlore.dev>
References: <99403@nixpkgs.nixlore.dev> <99403.patch.60f8a42d3aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99403#discussion_r530680692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uudeview/default.nix b/pkgs/tools/misc/uudeview/default.nix
> @@ -1,18 +1,35 @@
> [...]
> +
>    configureFlags = [ "--enable-tk=${tk.dev}" "--enable-tcl=${tcl}" ];
>  
> -  # https://wiki.tcl.tk/3577
> -  patches = [ ./matherr.patch ];
> +  patches = [
> +    # https://wiki.tcl.tk/3577
> +    ./matherr.patch

Why is this patch required? Renaming can be done with a command.
