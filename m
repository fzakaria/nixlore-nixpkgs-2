From: "WickedSmoke" <WickedSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Thu, 05 Oct 2023 01:13:50 +0000
Message-ID: <181866.rc1346654651@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1346654651
X-GitHub-Login: WickedSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    libXcursor
> +    libxml2
> +    faun
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # there's no `install` target

A make install target does exist.  It installs the dist/xu4.desktop item though, which for some reason is ignored and remade below.

Also, why does the binary get copied as $out/share/xu4?
