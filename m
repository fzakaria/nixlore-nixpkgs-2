From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Sat, 19 Nov 2022 00:11:56 +0000
Message-ID: <201579.rc1026987888@nixpkgs.nixlore.dev>
In-Reply-To: <201579.patch.83f00afa2630@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.patch.83f00afa2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1026987888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/asphyxia-core/default.nix b/pkgs/games/asphyxia-core/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      value=$(expr $shift_by + $value)
> +      echo -n $value | dd of=$out/bin/asphyxia-core bs=1 seek=$location conv=notrunc
> +    }
> +    fix_offset PAYLOAD_POSITION
> +    fix_offset PRELUDE_POSITION
> +  '';
> +  meta = with lib; {
> +    description = "Asphyxia CORE";

This should not just be the name of the program.
