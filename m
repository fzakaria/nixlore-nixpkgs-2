From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Wed, 28 Sep 2022 22:57:43 +0000
Message-ID: <192163.rc982925913@nixpkgs.nixlore.dev>
In-Reply-To: <192163.patch.f224b8a25133@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev> <192163.patch.f224b8a25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#discussion_r982925913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -17,26 +18,29 @@
>  , ApplicationServices
>  , Carbon
>  , AppKit
> +, wrapGAppsHook
> +, gobject-introspection
>  }:

```suggestion
}:

```
