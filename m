From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: init at 6.6.0
Date: Sun, 30 May 2021 01:42:46 +0000
Message-ID: <124177.rc642004733@nixpkgs.nixlore.dev>
In-Reply-To: <124177.patch.f31f03925c1a@nixpkgs.nixlore.dev>
References: <124177@nixpkgs.nixlore.dev> <124177.patch.f31f03925c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124177#discussion_r642004733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  qmakeFlags = [
> +    # Upnp library autodetection doesn't work
> +    "RS_UPNP_LIB=miniupnpc"
> +
> +    # These values are normally found from the .git folder
> +    "RS_MAJOR_VERSION=6"
> +    "RS_MINOR_VERSION=6"
> +    "RS_MINI_VERSION=0"

Please get them from the version via lib.versions.
