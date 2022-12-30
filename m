From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Fri, 30 Dec 2022 15:22:43 +0000
Message-ID: <206495.rc1059429916@nixpkgs.nixlore.dev>
In-Reply-To: <206495.rc1059275285@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev> <206495.rc1059275285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#discussion_r1059429916
X-GitHub-Login: zhaofengli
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

Yeah, I agree and the build stage overrides indeed look very fragile. I'll rework this in a bit.
