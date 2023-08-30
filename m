From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 10:54:08 +0000
Message-ID: <251015.rc1310083808@nixpkgs.nixlore.dev>
In-Reply-To: <251015.rc1309855537@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.rc1309855537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1310083808
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +      You can either do this by enabling the NixOS module `programs.quark-goldleaf`
> +      or by adding the package to `services.udev.packages`
> +    '';
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "quark-goldleaf";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.unix;

It works on Darwin without udev, in theory, so I'll do linux ++ darwin
