From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 01:31:06 +0000
Message-ID: <236695.rc1225993737@nixpkgs.nixlore.dev>
In-Reply-To: <236695.patch.302d6799455d@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.patch.302d6799455d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1225993737
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tiltfive/sdk.nix b/pkgs/games/tiltfive/sdk.nix
> @@ -0,0 +1,41 @@
> [...]
> +    chmod 755 $out/Native/lib/linux/x86_64/libTiltFiveNative.so
> +    chmod 755 $out/Utils/Linux/gameboard_transform
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tilt Five™ Glasses SDK";
> +    homepage = "https://docs.tiltfive.com/index.html";
> +    # Non-redistributable. See: license_sdk_en.txt, 2.1.2.

Do not forget sourceProvenance
