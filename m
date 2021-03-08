From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacpack: init at 1.36
Date: Mon, 08 Mar 2021 13:51:42 +0000
Message-ID: <115357.rc589435214@nixpkgs.nixlore.dev>
In-Reply-To: <115357.patch.8849ff05f59b@nixpkgs.nixlore.dev>
References: <115357@nixpkgs.nixlore.dev> <115357.patch.8849ff05f59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115357#discussion_r589435214
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/hacpack/default.nix b/pkgs/tools/compression/hacpack/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/The-4n/hacPack";
> +    description = "Make and repack Nintendo Switch NCAs/NSPs";
> +    license = licenses.gpl2Only;
> +    maintainers = [ maintainers.ivar ];
> +    platforms = platforms.unix;

Since it is failing on darwin can you either mark it as such or fix it?
