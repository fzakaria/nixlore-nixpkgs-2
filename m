From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Wed, 16 Feb 2022 02:25:32 +0000
Message-ID: <160192.rc807479727@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807448144@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807448144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r807479727
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  dontPatchShebangs = true;
> +
> +  buildPhase = ''
> +    runHook preBuild;
> +    runHook postBuild;
> +  '';
> +
> +  installPhase = ''

Well, I can if I set the BINDIR and LIBDIR variable, but it had thrown an error when I used the makefile even with those. I have to troubleshoot, then maybe it is possible.
