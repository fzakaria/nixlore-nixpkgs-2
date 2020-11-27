From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Fri, 27 Nov 2020 23:24:08 +0000
Message-ID: <99598.rc531806227@nixpkgs.nixlore.dev>
In-Reply-To: <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r531806227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  unpackPhase = ''
> +    mkdir -p source/iconnconfig
> +    mkdir -p source/PKControls
> +    cp -r $src/* source/iconnconfig
> +    cp -r $PKControls/* source/PKControls
> +  '';
> +
> +  sourceRoot = "source/iconnconfig";

Can this be exported in the pre section where it is used?
