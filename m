From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-sharp3: fixed build and removed broken flag.
Date: Sun, 12 Jul 2020 21:42:49 +0000
Message-ID: <92857.rc453366721@nixpkgs.nixlore.dev>
In-Reply-To: <92857.patch.f22f5fc52da2@nixpkgs.nixlore.dev>
References: <92857@nixpkgs.nixlore.dev> <92857.patch.f22f5fc52da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92857#discussion_r453366721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk-sharp/3.0.nix b/pkgs/development/libraries/gtk-sharp/3.0.nix
> @@ -14,29 +18,31 @@
> [...]
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
>      mono glib pango gtk3 GConf libglade libgnomecanvas
>      libgtkhtml libgnomeui libgnomeprint libgnomeprintui gtkhtml libxml2
>    ];
> 
> +  patches = [
> +    (fetchpatch {

Could you add a comment with explanation and link to the PR that produced the commit?
