From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Sun, 23 Jan 2022 22:24:54 +0000
Message-ID: <153228.rc790339174@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc790290969@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc790290969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r790339174
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    mkdir -p $out/share/pixmaps
> +    cp -R pixmaps/* $out/share/pixmaps/
> +  '';
> +
> +   meta = with lib; {
> +     description = "File manager with two panels side by side";
> +     homepage = "https://doublecmd.sourceforge.io/";
> +     license = licenses.gpl2;

applied in https://github.com/NixOS/nixpkgs/pull/153228/commits/fa6f1ccc024c9f3a727d18315c667d188c790f4f
