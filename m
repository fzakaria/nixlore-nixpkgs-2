From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Wed, 24 Jun 2020 21:51:14 +0000
Message-ID: <91255.rc445192271@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc444838819@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc444838819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r445192271
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath libs}"
> +
> +    substituteAll ${./ILSpy.desktop} $out/share/applications/ILSpy.desktop
> +
> +  '';
> +
> +  meta = with lib; {
> +    description = ".NET assembly browser and decompiler.";

done in 2d064c120915267b65d41a1d9f3ddd51021db4da
