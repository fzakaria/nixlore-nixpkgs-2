From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugs: init at 2.0.17
Date: Wed, 14 Jun 2023 08:09:54 +0000
Message-ID: <237608.rc1229195860@nixpkgs.nixlore.dev>
In-Reply-To: <237608.rc1229172337@nixpkgs.nixlore.dev>
References: <237608@nixpkgs.nixlore.dev> <237608.rc1229172337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237608#discussion_r1229195860
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ugs/default.nix b/pkgs/tools/misc/ugs/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = with lib; {
> +    description = "A cross-platform G-Code sender for GRBL, Smoothieware, TinyG and G2core.";
> +    homepage = "https://github.com/winder/Universal-G-Code-Sender";
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.gpl3;
> +    platforms = platforms.all;
> +  };

I also see it in other reviews, and disagree with it usually, especially when used in small lists like `meta` or `buildInputs`.
