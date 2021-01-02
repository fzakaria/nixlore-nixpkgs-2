From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: init at 2.4.3
Date: Sat, 02 Jan 2021 09:22:18 +0000
Message-ID: <98665.rc550862621@nixpkgs.nixlore.dev>
In-Reply-To: <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
References: <98665@nixpkgs.nixlore.dev> <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98665#discussion_r550862621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/stratagus.nix b/pkgs/games/wargus/stratagus.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_CXX_FLAGS=-Wno-error=format-overflow"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "strategy game engine";
> +    homepage = "https://wargus.github.io/stratagus.html";
> +    license = licenses.gpl2;

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
