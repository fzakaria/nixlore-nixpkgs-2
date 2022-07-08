From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 18:42:33 +0000
Message-ID: <177240.rc917060175@nixpkgs.nixlore.dev>
In-Reply-To: <177240.patch.38cc2b70ef3a@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.patch.38cc2b70ef3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917060175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        });
> +    in
> +      ''
> +        mkdir -p "$out/etc/udev/rules.d"
> +        cp ${writeText udevRulesName udevRules} $out/etc/udev/rules.d/${udevRulesName}
> +
> +        mkdir -p "$out/share/applications" "$out/share/pixmaps"
> +        cp ${desktopItem}/share/applications/* $out/share/applications

```suggestion
```
Use copyDesktopItems
