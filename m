From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstxtns-utils: init at 0.0.3
Date: Thu, 04 Mar 2021 23:46:11 +0000
Message-ID: <115151.rc587916421@nixpkgs.nixlore.dev>
In-Reply-To: <115151.patch.a7722c1c3deb@nixpkgs.nixlore.dev>
References: <115151@nixpkgs.nixlore.dev> <115151.patch.a7722c1c3deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115151#discussion_r587916421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/zstxtns-utils/default.nix b/pkgs/tools/text/zstxtns-utils/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    wrapProgram $out/bin/zstxtns-unmerge --prefix PATH ":" "${lib.makeBinPath [coreutils gnugrep]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "utilities to deal with text based name service databases";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ zseri ];
> +    platforms = platforms.linux;

This looks like a simple shell script which should work on all platforms, right?
