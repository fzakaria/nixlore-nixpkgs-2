From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Sun, 27 Dec 2020 20:02:16 +0000
Message-ID: <104848.rc549158118@nixpkgs.nixlore.dev>
In-Reply-To: <104848.rc549085847@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.rc549085847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r549158118
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stellarsolver/default.nix b/pkgs/development/libraries/stellarsolver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_TESTER=${if withTester then "on" else "off"}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/rlancaste/stellarsolver";
> +    description = "Astrometric plate solving library";
> +    license = licenses.gpl3;

Fixed, stellarsolver license is now licenses.gpl3Plus
