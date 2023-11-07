From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpserver: init at 0.19.0
Date: Tue, 07 Nov 2023 06:32:31 +0000
Message-ID: <258998.rc1384439624@nixpkgs.nixlore.dev>
In-Reply-To: <258998.rc1384110002@nixpkgs.nixlore.dev>
References: <258998@nixpkgs.nixlore.dev> <258998.rc1384110002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258998#discussion_r1384439624
X-GitHub-Login: FliegendeWurst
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

Yeah that's alright. Marking it as broken indicates that it should work, but doesn't at the moment. I'd put a comment with the error message next to the broken = line, to give future readers some context.

Lots of maintainers can't test Darwin builds of their packages.
