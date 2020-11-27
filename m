From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: Install manpage
Date: Fri, 27 Nov 2020 17:46:40 +0000
Message-ID: <105142.rc531715352@nixpkgs.nixlore.dev>
In-Reply-To: <105142.rc531615207@nixpkgs.nixlore.dev>
References: <105142@nixpkgs.nixlore.dev> <105142.rc531615207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105142#discussion_r531715352
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -29,6 +29,8 @@ in
>  
>        make install TARGETS='autostart_config' PREFIX=$out DESTDIR=$out
>  
> +      make install TARGETS='manpage' PREFIX=$out

we may want to install man-pages to a dedicated `man` output though.
