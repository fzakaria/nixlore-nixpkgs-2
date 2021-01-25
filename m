From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2006 -> 2012
Date: Mon, 25 Jan 2021 15:05:46 +0000
Message-ID: <110780.rc563793247@nixpkgs.nixlore.dev>
In-Reply-To: <110780.rc563790006@nixpkgs.nixlore.dev>
References: <110780@nixpkgs.nixlore.dev> <110780.rc563790006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110780#discussion_r563793247
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -37,7 +37,7 @@
>  , zlib
>  }:
>  let
> -  version = "2006";
> +  version = "2012";

The URL has both 8.1.0 and 2012. All their releases have two version numbers now. The 2006/2012 versioning is newer, so it seems like they are switching away from the 8.x and toward the [YYMM] format. Also when you go to download it the version dropdown has the 2012 version.
