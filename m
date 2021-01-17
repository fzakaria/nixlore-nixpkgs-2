From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btnx: init at 2019-07-11
Date: Sun, 17 Jan 2021 08:42:35 +0000
Message-ID: <109554.rc559098410@nixpkgs.nixlore.dev>
In-Reply-To: <109554.patch.b62c24025bd3@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev> <109554.patch.b62c24025bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554#discussion_r559098410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -167,6 +167,10 @@ in
>      deps = [ innoextract file-rename ]; }
>      ../build-support/setup-hooks/gog-unpack.sh;
>  
> +  btnx-config = callPackage ../applications/misc/btnx-config {
> +    inherit (gnome2) libglade;

It is either just libglade or libglademm.
