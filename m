From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Sun, 05 Mar 2023 16:32:33 +0000
Message-ID: <217402.rc1125696481@nixpkgs.nixlore.dev>
In-Reply-To: <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1125696481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xborders/default.nix b/pkgs/tools/X11/xborders/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  , python3Packages
> +  , fetchFromGitHub
> +  , libwnck
> +  , gtk3
> +  , libnotify
> +  , wrapGAppsHook
> +  , gobject-introspection
> +  , substituteAll

```suggestion
, fetchFromGitHub
, python3Packages
, gobject-introspection
, gtk3
, libnotify
, libwnck
, substituteAll
, wrapGAppsHook
```
