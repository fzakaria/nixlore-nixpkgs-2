From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 02 Aug 2021 08:02:29 +0000
Message-ID: <130380.rc680750867@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.634488aa608c@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.634488aa608c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r680750867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/mutter/3.38/fix-glitches-in-gala.patch b/pkgs/desktops/gnome/core/mutter/3.38/fix-glitches-in-gala.patch
> @@ -0,0 +1,28 @@
> [...]
> +--- a/clutter/clutter/clutter-actor.c
> ++++ b/clutter/clutter/clutter-actor.c
> +@@ -15926,7 +15926,7 @@ _clutter_actor_get_paint_volume_mutable (ClutterActor *self)
> +   if (_clutter_actor_get_paint_volume_real (self, &priv->paint_volume))
> +     {
> +       priv->paint_volume_valid = TRUE;
> +-      priv->needs_paint_volume_update = FALSE;
> ++      // priv->needs_paint_volume_update = FALSE;

```suggestion
```
