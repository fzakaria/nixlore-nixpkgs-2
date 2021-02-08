From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 08 Feb 2021 21:36:16 +0000
Message-ID: <112434.rc572390594@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.b2ca9d14afc1@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.b2ca9d14afc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r572390594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxbe/default.nix b/pkgs/development/python-modules/pyxbe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Library to work with XBE files";
> +    homepage = "https://github.com/mborgerson/pyxbe";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ fab ];
> +  };
> +}
> +

One new line to much.
