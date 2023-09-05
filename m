From: "onur-ozkan" <onur-ozkan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbs: init at 1.0.0
Date: Tue, 05 Sep 2023 14:38:18 +0000
Message-ID: <253403.rc1315998534@nixpkgs.nixlore.dev>
In-Reply-To: <253403.rc1315836976@nixpkgs.nixlore.dev>
References: <253403@nixpkgs.nixlore.dev> <253403.rc1315836976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253403#discussion_r1315998534
X-GitHub-Login: onur-ozkan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sbs/default.nix b/pkgs/tools/X11/sbs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [ imlib2 libX11 libXinerama ];
> +
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +    make ${pname}
> +    mv ${pname} $out/bin/.
> +  '';

Yeah that works, changed it. Sorry, still learning how the packaging works for Nix :)
