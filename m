From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Sun, 03 Nov 2024 12:25:52 +0000
Message-ID: <238757.rc1826970837@nixpkgs.nixlore.dev>
In-Reply-To: <238757.patch.c609f1e37134@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.patch.c609f1e37134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1826970837
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttaenc/package.nix b/pkgs/by-name/tt/ttaenc/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    homepage = "https://sourceforge.net/projects/tta/";
> +    license = with licenses; [
> +      gpl3Only
> +      lgpl3Only
> +    ];
> +    platforms = platforms.all;
> +    mainProgram = "ttaenc";
> +    maintainers = with maintainers; [ natsukagami ];

```suggestion
  meta = {
    description = "Lossless compressor for multichannel 8, 16 and 24 bits audio data, with the ability of password data protection";
    homepage = "https://sourceforge.net/projects/tta/";
    license = with lib.licenses; [
      gpl3Only
      lgpl3Only
    ];
    platforms = lib.platforms.all;
    mainProgram = "ttaenc";
    maintainers = with lib.maintainers; [ natsukagami ];
```
