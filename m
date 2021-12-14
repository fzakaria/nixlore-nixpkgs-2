From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbmark: init at 0.3
Date: Tue, 14 Dec 2021 23:11:38 +0000
Message-ID: <150584.rc769117390@nixpkgs.nixlore.dev>
In-Reply-To: <150584.rc768071917@nixpkgs.nixlore.dev>
References: <150584@nixpkgs.nixlore.dev> <150584.rc768071917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150584#discussion_r769117390
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fbmark/default.nix b/pkgs/tools/misc/fbmark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Linux Framebuffer Benchmark";
> +    homepage = "https://github.com/caramelli/fbmark";
> +    license = licenses.gpl3Only;

the license headers of the fb_*.c files

https://github.com/caramelli/fbmark/blob/c6eddced28efd544db10cad1d87e760ad830cdc0/fb_mandelbrot.c#L7-L8
