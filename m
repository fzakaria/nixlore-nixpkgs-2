From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.emoji-selector: init at v19
Date: Wed, 15 Jul 2020 02:24:07 +0000
Message-ID: <93155.rc454751522@nixpkgs.nixlore.dev>
In-Reply-To: <93155.patch.b3870815c43d@nixpkgs.nixlore.dev>
References: <93155@nixpkgs.nixlore.dev> <93155.patch.b3870815c43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93155#discussion_r454751522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/emoji-selector/default.nix b/pkgs/desktops/gnome-3/extensions/emoji-selector/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/gnome-shell/extensions
> +    cp -r ${uuid} $out/share/gnome-shell/extensions
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "This GNOME shell extension provides a searchable popup menu displaying most emojis";

```suggestion
      "GNOME Shell extension providing a searchable popup menu displaying most emojis";
```
