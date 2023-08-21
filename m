From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smuxi: init at unstable-2023-07-01
Date: Mon, 21 Aug 2023 16:21:35 +0000
Message-ID: <249831.rc1300352448@nixpkgs.nixlore.dev>
In-Reply-To: <249831.r1587406589@nixpkgs.nixlore.dev>
References: <249831@nixpkgs.nixlore.dev> <249831.r1587406589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249831#discussion_r1300352448
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/smuxi/default.nix b/pkgs/applications/networking/instant-messengers/smuxi/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +, gettext
> +, mono
> +, stfl
> +, makeWrapper, lib
> +, guiSupport ? true
> +, gtk-sharp-2_0
> +, gdk-pixbuf
> +, gnome2

```suggestion
, pango
```
