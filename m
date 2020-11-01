From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 01 Nov 2020 09:39:00 +0000
Message-ID: <102235.rc515599025@nixpkgs.nixlore.dev>
In-Reply-To: <102235.rc515534464@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.rc515534464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515599025
X-GitHub-Login: aszlig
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

Okay, but still, I find `opencore` a bit confusing, so why not just call those files `core.nix` and `gtk.nix`? IMO, the `open` doesn't really add anything in value.
