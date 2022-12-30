From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Fri, 30 Dec 2022 07:37:33 +0000
Message-ID: <206495.rc1059275285@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#discussion_r1059275285
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/bambu-studio.nix b/pkgs/applications/misc/prusa-slicer/bambu-studio.nix
> @@ -0,0 +1,88 @@
> [...]
> +      homepage = "https://github.com/bambulab/BambuStudio";
> +      license = licenses.agpl3;
> +      maintainers = with maintainers; [ zhaofengli ];
> +      mainProgram = "bambu-studio";
> +    };
> +  } // args;
> +
> +  prusa-slicer' = prusa-slicer.override {

@cab404 who maintains super-slicer and me discussed somewhere (I can't find it ATM) that it makes sense to not use overrides for prusa-slicer anymore as there are quite a lot of differences now, i.e. super-slicer might be moved to an independent package, even if it involves some duplication. From the length of this file it looks like that might be a good idea for Bambo-Studio. What do you think?
