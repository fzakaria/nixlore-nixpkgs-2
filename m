From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-text-editor: init at 41.1
Date: Fri, 31 Dec 2021 04:19:41 +0000
Message-ID: <152739.rc776921969@nixpkgs.nixlore.dev>
In-Reply-To: <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
References: <152739@nixpkgs.nixlore.dev> <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152739#discussion_r776921969
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +
> +  passthru = {
> +    updateScript = gnome.updateScript {
> +      packageName = "gnome-text-editor";
> +      attrPath = "gnome-text-editor";

You can remove this line since it will default to `packageName`.
