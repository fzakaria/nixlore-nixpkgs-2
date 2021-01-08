From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.unite-shell: init at 44
Date: Fri, 08 Jan 2021 21:14:10 +0000
Message-ID: <108714.rc554194156@nixpkgs.nixlore.dev>
In-Reply-To: <108714.patch.2c9a72d98eb9@nixpkgs.nixlore.dev>
References: <108714@nixpkgs.nixlore.dev> <108714.patch.2c9a72d98eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108714#discussion_r554194156
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix b/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Unite is a GNOME Shell extension which makes a few layout tweaks to the top panel and removes window decorations to make it look like Ubuntu Unity Shell.";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ rhoriguchi ];
> +    homepage = "https://github.com/hardpixel/unite-shell";
> +    broken = stdenv.lib.versionAtLeast gnome3.gnome-shell.version "3.32";

```suggestion
    broken = versionAtLeast gnome3.gnome-shell.version "3.32";
```
