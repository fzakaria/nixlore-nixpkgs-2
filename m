From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devour: init at 12
Date: Wed, 11 Nov 2020 00:59:27 +0000
Message-ID: <103227.rc520974308@nixpkgs.nixlore.dev>
In-Reply-To: <103227.patch.8e995109f28c@nixpkgs.nixlore.dev>
References: <103227@nixpkgs.nixlore.dev> <103227.patch.8e995109f28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103227#discussion_r520974308
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/devour/default.nix b/pkgs/tools/X11/devour/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm555 -t $out/bin devour
> +  '';
> +
> +  buildInputs = [ libX11 ];
> +
> +  meta = with stdenv.lib; {

You should add the `meta.license` attribute.
