From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] questdb: init at 7.1.3
Date: Tue, 06 Jun 2023 12:03:47 +0000
Message-ID: <234069.rc1219513504@nixpkgs.nixlore.dev>
In-Reply-To: <234069.patch.0cddbe54736b@nixpkgs.nixlore.dev>
References: <234069@nixpkgs.nixlore.dev> <234069.patch.0cddbe54736b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234069#discussion_r1219513504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/questdb/default.nix b/pkgs/servers/nosql/questdb/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ jre ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp questdb.sh $out/bin
> +    cp questdb.jar $out/bin

This presumable belongs more into $out/share or so
