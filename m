From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2006 -> 2012
Date: Mon, 25 Jan 2021 15:01:25 +0000
Message-ID: <110780.rc563790006@nixpkgs.nixlore.dev>
In-Reply-To: <110780.patch.a25b47a45903@nixpkgs.nixlore.dev>
References: <110780@nixpkgs.nixlore.dev> <110780.patch.a25b47a45903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110780#discussion_r563790006
X-GitHub-Login: SuperSandro2000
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

Why is the version different from the one in the URL? Maybe this should be unified and an update script added?
