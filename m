From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grakn: init at 2.0.0-alpha-9
Date: Mon, 15 Mar 2021 17:45:30 +0000
Message-ID: <116392.rc594552898@nixpkgs.nixlore.dev>
In-Reply-To: <116392.patch.305414489278@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev> <116392.patch.305414489278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392#discussion_r594552898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,77 @@
> [...]
> +    sha256 = "04g5n6nhffs1gc8gzmrblz6sv74sgi9c9vk6b3dsh2133zm8h8mk";
> +  };
> +  windowsSrc = fetchzip {
> +    url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-windows-2.0.0-alpha-9.zip";
> +    sha256 = "05gzpxwyscj63lqcl2nydfzqq7911a0wai2gm6hzqjqdadl9r363";
> +  };
> +  macSrc = fetchzip {
> +    url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-mac-2.0.0-alpha-9.zip";

All those versions numbers should be derived from version.
