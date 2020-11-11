From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archi: init at 4.7.1
Date: Wed, 11 Nov 2020 08:47:52 +0000
Message-ID: <103355.rc521203419@nixpkgs.nixlore.dev>
In-Reply-To: <103355.patch.71866d5393e2@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev> <103355.patch.71866d5393e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355#discussion_r521203419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/Archi/default.nix b/pkgs/tools/misc/Archi/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://www.archimatetool.com/downloads/archi/Archi-Linux64-${version}.tgz";
> +        sha256 = "0sd57cfnh5q2p17sd86c8wgmqyipg29rz6iaa5brq8mwn8ps2fdw";
> +      }
> +    else if stdenv.hostPlatform.system == "x86_64-linux" then

That is the same as the one above. Did you mean x86_64-darwin?
