From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: init at 0.5.6
Date: Fri, 11 Feb 2022 10:56:07 +0000
Message-ID: <158229.rc804544664@nixpkgs.nixlore.dev>
In-Reply-To: <158229.rc804501212@nixpkgs.nixlore.dev>
References: <158229@nixpkgs.nixlore.dev> <158229.rc804501212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158229#discussion_r804544664
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    install -m644 {..,$out/share/licenses/furnace}/LICENSE
> +    cp -r ../papers $out/share/doc/furnace/
> +    cp -r ../demos $out/share/furnace/
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };

I use maintainers/scripts/update.nix instead of nix-update.
