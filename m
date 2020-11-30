From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: manpage location, app icon
Date: Mon, 30 Nov 2020 17:04:16 +0000
Message-ID: <105450.rc532754435@nixpkgs.nixlore.dev>
In-Reply-To: <105450.patch.aee55259f9a4@nixpkgs.nixlore.dev>
References: <105450@nixpkgs.nixlore.dev> <105450.patch.aee55259f9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105450#discussion_r532754435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -56,13 +56,15 @@ python3.pkgs.buildPythonApplication rec {
>    postInstall = ''
>      rmdir $libdir/mcomix/mcomix
>      cp man/* $out/share/man/man1/
> +    mv $out/share/man/man1/mcomix.1 $out/share/man/man1/${pname}.1

Please use installManPage.
