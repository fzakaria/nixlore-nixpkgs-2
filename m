From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I8kutils: init at c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4
Date: Sat, 21 Aug 2021 03:14:58 +0000
Message-ID: <132337.rc693294683@nixpkgs.nixlore.dev>
In-Reply-To: <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
References: <132337@nixpkgs.nixlore.dev> <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132337#discussion_r693294683
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i8kutils/default.nix b/pkgs/os-specific/linux/i8kutils/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    chmod +rx $out/bin/i8kfan $out/bin/i8kmon
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tools to control and monitor fans on some Dell laptops";
> +    license = licenses.gpl2Plus;

had me going for a second -- the `COPYING` file in that repo is GPLv3 but the headers do say "2 or later"... weird...
