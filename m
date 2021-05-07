From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Fri, 07 May 2021 21:55:06 +0000
Message-ID: <122107.rc628558202@nixpkgs.nixlore.dev>
In-Reply-To: <122107.rc628536207@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.rc628536207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628558202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -138,8 +138,8 @@ in
>    gitolite = handleTest ./gitolite.nix {};
>    gitolite-fcgiwrap = handleTest ./gitolite-fcgiwrap.nix {};
>    glusterfs = handleTest ./glusterfs.nix {};
> -  gnome3 = handleTest ./gnome3.nix {};
> -  gnome3-xorg = handleTest ./gnome3-xorg.nix {};
> +  gnome = handleTest ./gnome.nix {};

This should be fine (as I see you updated the `tested` job, too).  It will be like removing the gnome3 job and adding a gnome job; I don't think there's any way around that.  Well, overall I rather see more potential costs from these mass "renamings" in code.
