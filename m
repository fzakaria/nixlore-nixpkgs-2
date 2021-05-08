From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcd: init at 1.2
Date: Sat, 08 May 2021 20:43:36 +0000
Message-ID: <122153.rc628794381@nixpkgs.nixlore.dev>
In-Reply-To: <122153.rc628788359@nixpkgs.nixlore.dev>
References: <122153@nixpkgs.nixlore.dev> <122153.rc628788359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122153#discussion_r628794381
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xcd/default.nix b/pkgs/tools/misc/xcd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ ncurses ];
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $pname $out/bin/$pname
> +    runHook postInstall
> +  '';
> +
> +  meta = {

fixed
