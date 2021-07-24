From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-indicator: init at 1.0.1
Date: Sat, 24 Jul 2021 07:47:34 +0000
Message-ID: <131303.rc675964639@nixpkgs.nixlore.dev>
In-Reply-To: <131303.patch.15873b09f866@nixpkgs.nixlore.dev>
References: <131303@nixpkgs.nixlore.dev> <131303.patch.15873b09f866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131303#discussion_r675964639
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-indicator/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-indicator/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ glib intltool libappindicator-gtk2 libtool pidgin ];
> +
> +  meta = {
> +    description = "A AppIndicator/KStatusNotifierItem Plugin for Pidgin";
> +    homepage = "https://github.com/philipl/pidgin-indicator";
> +    maintainers = with lib.maintainers; [ imalison ];
> +    license = lib.licenses.gpl2;
> +    platforms = with lib.platforms; linux;

```suggestion
    platforms = platforms.linux;
```
Should also run on other platforms as well, no?
