From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpserver: init at 0.19.0
Date: Mon, 06 Nov 2023 23:38:38 +0000
Message-ID: <258998.rc1384175349@nixpkgs.nixlore.dev>
In-Reply-To: <258998.rc1384110002@nixpkgs.nixlore.dev>
References: <258998@nixpkgs.nixlore.dev> <258998.rc1384110002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258998#discussion_r1384175349
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhttpserver/package.nix b/pkgs/by-name/li/libhttpserver/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "C++ library for creating an embedded Rest HTTP server (and more)";
> +    homepage = "https://github.com/etr/libhttpserver";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ pongo1231 ];
> +    platforms = platforms.unix;

The library should run on mac from what I've gathered so I'll set it as broken on darwin for now - I won't be able to fix it for that platform however.
