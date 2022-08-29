From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-icon-theme: init at 2022-02-28
Date: Mon, 29 Aug 2022 23:52:22 +0000
Message-ID: <188852.rc957882415@nixpkgs.nixlore.dev>
In-Reply-To: <188852.patch.96f44883129e@nixpkgs.nixlore.dev>
References: <188852@nixpkgs.nixlore.dev> <188852.patch.96f44883129e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188852#discussion_r957882415
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/fluent-icon-theme/default.nix b/pkgs/data/icons/fluent-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, stdenvNoCC
> +, fetchFromGitHub
> +, gtk3
> +, hicolor-icon-theme
> +, jdupes
> +, roundedIcons ? false
> +, blackPanelIcons ? false
> +, colorVariant ? []

```suggestion
, colorVariants ? []
```
Shouldn't this be called `colorVariants`, since you can specify more than one?
