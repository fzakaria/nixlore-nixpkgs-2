From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 13:44:52 +0000
Message-ID: <181866.rc3039738099@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1378131590@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1378131590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039738099
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libXcursor
> +    faun
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # The `install` target references some files with unknown license
> +  installPhase =

This was already applied in the current version of the file.
