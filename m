From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SoliCurses: init at unstable-2022-02-13
Date: Fri, 14 Oct 2022 02:58:54 +0000
Message-ID: <195694.rc995293510@nixpkgs.nixlore.dev>
In-Reply-To: <195694.rc994076764@nixpkgs.nixlore.dev>
References: <195694@nixpkgs.nixlore.dev> <195694.rc994076764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195694#discussion_r995293510
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/solicurses/default.nix b/pkgs/games/solicurses/default.nix
> @@ -0,0 +1,38 @@
> [...]
> + preBuild = ''
> +   cd build
> + '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ls -R
> +    install SoliCurses.out $out/bin/solicurses
> +  '';

Sorry, I forgot the flag `-D`.

The command is `install SoliCurses.out -D $out/bin/solicurses`
 `
