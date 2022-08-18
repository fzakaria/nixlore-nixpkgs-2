From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pacmc: init at 0.5.2
Date: Thu, 18 Aug 2022 14:38:44 +0000
Message-ID: <177032.rc949228978@nixpkgs.nixlore.dev>
In-Reply-To: <177032.patch.d42bbe534451@nixpkgs.nixlore.dev>
References: <177032@nixpkgs.nixlore.dev> <177032.patch.d42bbe534451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177032#discussion_r949228978
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/pacmc/default.nix b/pkgs/tools/games/minecraft/pacmc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An easy-to-use package manager for Minecraft mods";
> +    homepage = "https://github.com/jakobkmar/pacmc";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ fschwalbe ];
> +    platforms = platforms.all;
> +  };

Add `sourceProvenance = with sourceTypes; [ binaryBytecode ]` to `meta`.
