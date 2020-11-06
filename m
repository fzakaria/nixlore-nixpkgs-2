From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiv: init at 1.1.0
Date: Fri, 06 Nov 2020 00:26:59 +0000
Message-ID: <100585.rc518451810@nixpkgs.nixlore.dev>
In-Reply-To: <100585.rc518436712@nixpkgs.nixlore.dev>
References: <100585@nixpkgs.nixlore.dev> <100585.rc518436712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100585#discussion_r518451810
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiv/default.nix b/pkgs/applications/misc/tiv/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  preConfigure = "cd src/main/cpp";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/stefanhaustein/TerminalImageViewer";
> +    description = "Small C++ program to display images in a (modern) terminal using RGB ANSI codes and unicode block graphics characters";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ magnetophon ];
> +    platforms = platforms.linux;

Done.
