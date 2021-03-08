From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacpack: init at 1.36
Date: Mon, 08 Mar 2021 14:27:20 +0000
Message-ID: <115357.rc589459916@nixpkgs.nixlore.dev>
In-Reply-To: <115357.rc589435214@nixpkgs.nixlore.dev>
References: <115357@nixpkgs.nixlore.dev> <115357.rc589435214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115357#discussion_r589459916
X-GitHub-Login: IvarWithoutBones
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

Oops, meant to mark this as linux-only. I unfortunately do not have a darwin machine to test this on, so I'll leave adding support for that up to someone else.
