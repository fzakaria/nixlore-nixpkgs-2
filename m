From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pop-shell: init at 1.0.0
Date: Mon, 18 Jan 2021 18:51:50 +0000
Message-ID: <102150.rc559748668@nixpkgs.nixlore.dev>
In-Reply-To: <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
References: <102150@nixpkgs.nixlore.dev> <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102150#discussion_r559748668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ glib nodePackages.typescript ];
> +
> +  postInstall = ''
> +    mv $out/usr/* $out
> +    rmdir $out/usr
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
