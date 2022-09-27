From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Tue, 27 Sep 2022 05:50:30 +0000
Message-ID: <192163.rc980774081@nixpkgs.nixlore.dev>
In-Reply-To: <192163.rc977792552@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev> <192163.rc977792552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#discussion_r980774081
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -17,28 +17,33 @@
> [...]
>      pkg-config
>      perl
>      copyDesktopItems
> +    wrapGAppsHook # FIX: No GSettings schemas are installed on the system
> +    gobject-introspection
>    ];
>  
> +  cargoPatches = [ ./treesitterfix.patch ];

Bumping again @SuperSandro2000, I've got changes from yesterday according to your comments
