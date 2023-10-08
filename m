From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add libopenraw
Date: Sun, 08 Oct 2023 17:13:16 +0000
Message-ID: <259790.rc1349748312@nixpkgs.nixlore.dev>
In-Reply-To: <259790.patch.efcd1d6e99e4@nixpkgs.nixlore.dev>
References: <259790@nixpkgs.nixlore.dev> <259790.patch.efcd1d6e99e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259790#discussion_r1349748312
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopenraw/default.nix b/pkgs/development/libraries/libopenraw/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  configureFlags = [ "--disable-maintainer-mode" ];
> +
> +  meta = with lib; {
> +    description = "RAW camerafile decoding library";
> +    homepage = "https://libopenraw.freedesktop.org";
> +    license = licenses.lgpl3Plus;

`meta.maintainers` should be set
