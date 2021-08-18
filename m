From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collectd: clean up building with custom plugins
Date: Wed, 18 Aug 2021 21:52:35 +0000
Message-ID: <134352.rc691629853@nixpkgs.nixlore.dev>
In-Reply-To: <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev> <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352#discussion_r691629853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
> @@ -43,302 +46,95 @@
>  }:
>  
>  let
> -  # All plugins and their dependencies.
> -  # Please help complete this!
> +  inherit (darwin.apple_sdk.frameworks) IOKit;

I meant more something like https://github.com/NixOS/nixpkgs/blob/84de5d7ae2926e7cc8cd753833a8d48868b9160c/pkgs/top-level/all-packages.nix#L296 in here https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/collectd/default.nix#L8
