From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Thu, 29 Jun 2023 14:09:36 +0000
Message-ID: <234486.rc1246676604@nixpkgs.nixlore.dev>
In-Reply-To: <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1246676604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      owner = "kra-mo";
> +      repo = "cartridges";
> +      rev = "v${version}";
> +      sha256 = "sha256-pOGsuhsBZTFcq+1xsHXtBabV8i9pQw3w6UJnVE3EihM=";
> +    };
> +
> +    buildInputs = [
> +      gobject-introspection

That goes to nativeBuildInputs
