From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 01 Nov 2020 14:35:37 +0000
Message-ID: <102235.rc515629778@nixpkgs.nixlore.dev>
In-Reply-To: <102235.rc515534464@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.rc515534464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515629778
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4302,7 +4306,10 @@ in {
>  
>    paperspace = callPackage ../development/python-modules/paperspace { };
>  
> +  openpaperwork-core = callPackage ../applications/office/paperwork/opencore.nix { };
> +  openpaperwork-gtk = callPackage ../applications/office/paperwork/opengtk.nix { };

See the top-level directory of https://gitlab.gnome.org/World/OpenPaperwork/paperwork for the source
paperwork-gtk is default.nix and openpaperwork-gtk is in opengtk.nix
The latter is supposed to only contain reusable components.
