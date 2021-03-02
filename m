From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Tue, 02 Mar 2021 16:08:14 +0000
Message-ID: <114776.rc585698099@nixpkgs.nixlore.dev>
In-Reply-To: <114776.patch.c9b141a3b260@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev> <114776.patch.c9b141a3b260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#discussion_r585698099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -25,16 +25,18 @@
>  , unzip
>  , wget
>  }:
> -
> +let
> +  srcFlavor = "Linux";

Why are we introducing this? It can't be overwritten right now.
