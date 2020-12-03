From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: Fix startup issues and unbreak the derivation.
Date: Thu, 03 Dec 2020 15:43:03 +0000
Message-ID: <105793.rc535346946@nixpkgs.nixlore.dev>
In-Reply-To: <105793.patch.94ea153b37bd@nixpkgs.nixlore.dev>
References: <105793@nixpkgs.nixlore.dev> <105793.patch.94ea153b37bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105793#discussion_r535346946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mapmap/default.nix b/pkgs/applications/video/mapmap/default.nix
> @@ -37,6 +39,8 @@ mkDerivation rec {
>      gst_all_1.gst-vaapi
>    ];
>  
> +  patches = [ ./message-handler-segfault.patch ];

Can you please use fetchpatch?
