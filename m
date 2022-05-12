From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: 0.6.4 -> 0.8.21, add myself as maintainer
Date: Thu, 12 May 2022 03:52:46 +0000
Message-ID: <172408.rc870924266@nixpkgs.nixlore.dev>
In-Reply-To: <172408.rc869878538@nixpkgs.nixlore.dev>
References: <172408@nixpkgs.nixlore.dev> <172408.rc869878538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172408#discussion_r870924266
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aravis/default.nix b/pkgs/development/libraries/aravis/default.nix
> @@ -1,85 +1,77 @@
> [...]
> +, glib
> +, libxml2
> +, gobject-introspection
> +
> +, enableGstPlugin ? true
> +, enableViewer ? true
> +, gst_all_1 ? null
> +, hicolor-icon-theme ? null

You can leave the asserts.
